/-
  Audit.lean -- independent soundness and hypothesis audit for a Lean 4.35 development.

  Commands
  * `#audit n`               : axioms, shortcut markers, declaration kind, transitive
                               dependency count, and the statement's hypotheses.
  * `#audit_cone n`          : the non-toolchain part of the transitive dependency cone.
  * `#audit_hyp n`           : the hypotheses of `n`'s statement.
  * `#audit_discharge n pre` : for every hypothesis of `n`, search declarations below
                               `pre` for a proof of exactly that hypothesis, and report
                               the axioms each candidate rests on.
  * `#audit_scan pre`        : scan every constant below `pre` and report axiom
                               declarations, `sorryAx`, `native_decide`
                               (ofReduceBool/ofReduceNat/trustCompiler) users, and
                               unsafe definitions.

  Nothing here proves mathematics; it checks what an existing proof term rests on.
-/
import Lean

open Lean Elab Command Meta

namespace Audit

/-- Axioms accepted as standard for a classical development. -/
def stdAxioms : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]

/-- Axiom names that mean a proof was skipped (`sorryAx`) or outsourced to the
compiler (`native_decide`, `bv_decide`, which declare axioms named `_native..._ax`
in Lean 4.35; older toolchains use `Lean.ofReduceBool`/`Lean.trustCompiler`). -/
def isShortcutAxiom (n : Name) : Bool :=
  n == ``sorryAx ||
  let s := n.toString
  s.contains "_native" || s.contains "ofReduceBool" || s.contains "ofReduceNat" ||
  s.contains "trustCompiler"

/-- Axioms that mean a proof was skipped (`sorryAx`). -/
def isSorryAxiom (n : Name) : Bool := n == ``sorryAx

/-- Axioms that mean a proof was outsourced to compiled code. -/
def isNativeAxiom (n : Name) : Bool :=
  let s := n.toString
  s.contains "_native" || s.contains "ofReduceBool" || s.contains "ofReduceNat" ||
  s.contains "trustCompiler"

/-- The shortcut axioms among `axs`. -/
def shortcutAxioms (axs : Array Name) : Array Name := axs.filter isShortcutAxiom

/-- Root namespaces that belong to the toolchain rather than the audited project. -/
def toolchainRoots : Array Name := #[`Mathlib, `Lean, `Std, `Init, `Lake, `Batteries, `Cslib]

def kindStr : ConstantInfo → String
  | .axiomInfo _  => "axiom"
  | .defnInfo v   => if v.safety == .unsafe then "unsafe-def" else "def"
  | .thmInfo _    => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _   => "quot"
  | .inductInfo _ => "inductive"
  | .ctorInfo _   => "ctor"
  | .recInfo _    => "recursor"

/-- Transitive syntactic set of constants reachable from `root` through the
types and values in the environment. -/
partial def depSet (env : Environment) (root : Name) : NameSet :=
  let rec go (seen : NameSet) (todo : List Name) : NameSet :=
    match todo with
    | [] => seen
    | c :: rest =>
      if seen.contains c then go seen rest
      else
        let seen := seen.insert c
        let next : List Name :=
          match env.find? c with
          | none => []
          | some ci =>
            let t := ci.type.getUsedConstants.toList
            let v := match ci.value? with
              | some e => e.getUsedConstants.toList
              | none => []
            t ++ v
        go seen (next ++ rest)
  go {} [root]

/-- Is the name a project name (i.e. not a toolchain name)? -/
def isProjectName (n : Name) : Bool :=
  let root := n.components.headD .anonymous
  !toolchainRoots.contains root

/-- Hypotheses of a statement, as a telescope of local declarations. -/
def hypsOf (type : Expr) : MetaM (Array (Name × Expr)) :=
  forallTelescopeReducing type fun xs _ =>
    xs.mapM fun x => do
      let t ← inferType x
      return (x.fvarId!.name, t)

/-- Search declarations below `pre` whose type is definitionally the target. -/
def findProofs (target : Expr) (pre : Name) (exclude : Name) :
    MetaM (Array (Name × Array Name)) := do
  let env ← getEnv
  let mut out := #[]
  for (c, ci) in env.constants.toList do
    if c == exclude then continue
    if !pre.isPrefixOf c then continue
    let ty? : Option Expr :=
      match ci with
      | .thmInfo v  => some v.type
      | .defnInfo v => some v.type
      | _           => none
    if let some ty := ty? then
      let ok ← try
        withoutModifyingState <| withNewMCtxDepth <|
          withTransparency .default <| withOptions (·.set `maxRecDepth 100000) <|
            isDefEq ty target
      catch _ => pure false
      if ok then
        let axs ← Lean.collectAxioms c
        out := out.push (c, axs)
  return out

end Audit

open Audit

/-- One-line soundness report for a declaration. -/
syntax (name := auditCmd) "#audit " ident : command

elab_rules : command
  | `(#audit $n:ident) => do
    let env ← getEnv
    let some ci := env.find? n.getId
      | logError m!"#audit: unknown constant `{n.getId}`"; return
    let axs ← Lean.collectAxioms n.getId
    let risky := shortcutAxioms axs
    let unusual := (axs.filter fun a => !stdAxioms.contains a).toList.map toString
    let stdUsed := (axs.filter fun a => stdAxioms.contains a).toList.map toString
    let deps := depSet env n.getId
    let projDeps := deps.toArray.filter isProjectName
    let hyps ← liftCoreM <| MetaM.run' <| hypsOf ci.type
    let sorryUsed := risky.any isSorryAxiom
    let nativeUsed := risky.any isNativeAxiom
    logInfo m!"AUDIT {n.getId} kind={kindStr ci} axioms=[{",".intercalate unusual}] std=[{",".intercalate stdUsed}] \
      sorry={sorryUsed} native={nativeUsed} \
      axiomDecl={(match ci with | .axiomInfo _ => true | _ => false)} \
      deps={deps.toArray.size} projDeps={projDeps.size} hyps={hyps.size}"
    for (x, t) in hyps do
      logInfo m!"    hyp {x} : {t}"

/-- The project-level part of the dependency cone. -/
syntax (name := auditConeCmd) "#audit_cone " ident : command

elab_rules : command
  | `(#audit_cone $n:ident) => do
    let env ← getEnv
    let some _ := env.find? n.getId
      | logError m!"#audit_cone: unknown constant `{n.getId}`"; return
    let deps := depSet env n.getId
    let sorted := (deps.toArray.filter isProjectName).qsort Name.lt
    logInfo m!"CONE {n.getId} projectDeps={sorted.size}"
    let mut line := ""
    for d in sorted do
      line := line ++ toString d ++ " "
      if line.length > 100 then
        logInfo m!"  {line}"
        line := ""
    if line.length > 0 then logInfo m!"  {line}"

/-- Hypotheses of a statement. -/
syntax (name := auditHypCmd) "#audit_hyp " ident : command

elab_rules : command
  | `(#audit_hyp $n:ident) => do
    let env ← getEnv
    let some ci := env.find? n.getId
      | logError m!"#audit_hyp: unknown constant `{n.getId}`"; return
    let hyps ← liftCoreM <| MetaM.run' <| hypsOf ci.type
    logInfo m!"HYPS {n.getId} count={hyps.size}"
    for (x, t) in hyps do
      logInfo m!"  {x} : {t}"

/-- For every hypothesis of `n`, search declarations below `pre` for a proof of
exactly that hypothesis. -/
syntax (name := auditDischargeCmd) "#audit_discharge " ident ident : command

elab_rules : command
  | `(#audit_discharge $n:ident $pre:ident) => do
    let env ← getEnv
    let some ci := env.find? n.getId
      | logError m!"#audit_discharge: unknown constant `{n.getId}`"; return
    let hyps ← liftCoreM <| MetaM.run' <| hypsOf ci.type
    logInfo m!"DISCHARGE {n.getId} searching below {pre.getId}"
    for (x, t) in hyps do
      if t.hasFVar then
        logInfo m!"  DEPENDS {x} : {t} (statement mentions a variable, not dischargeable)"
        continue
      unless ← liftCoreM (MetaM.run' (isProp t)) do
        logInfo m!"  DATA {x} : {t}"
        continue
      let hits ← liftCoreM <| MetaM.run' <|
        (try findProofs t pre.getId n.getId catch _ => pure #[])
      if hits.isEmpty then
        logInfo m!"  OPEN {x} : {t}"
      else
        for (c, axs) in hits do
          let risky := shortcutAxioms axs
          let unusual :=
            (axs.filter fun a => !stdAxioms.contains a).toList.map toString
          logInfo m!"  PROVED {x} : {t} by {c} \
            (sorry={risky.any isSorryAxiom}, unusual=[{",".intercalate unusual}])"

/-- Scan a name prefix for soundness problems. -/
syntax (name := auditScanCmd) "#audit_scan " ident : command

elab_rules : command
  | `(#audit_scan $pre:ident) => do
    let env ← getEnv
    let p := pre.getId
    let mut total : Nat := 0
    let mut thms : Nat := 0
    let mut axiomDecls : Array Name := #[]
    let mut sorryUsers : Array Name := #[]
    let mut nativeUsers : Array Name := #[]
    let mut unusualUsers : Array (Name × List String) := #[]
    let mut unsafeDecls : Array Name := #[]
    for (c, ci) in env.constants.toList do
      if !p.isPrefixOf c then continue
      total := total + 1
      match ci with
      | .thmInfo _ =>
        thms := thms + 1
        let axs ← Lean.collectAxioms c
        if axs.any isSorryAxiom then sorryUsers := sorryUsers.push c
        if axs.any isNativeAxiom then nativeUsers := nativeUsers.push c
        let unusual := (axs.filter fun a => !stdAxioms.contains a).toList.map toString
        if !unusual.isEmpty then unusualUsers := unusualUsers.push (c, unusual)
      | .axiomInfo _ => axiomDecls := axiomDecls.push c
      | .defnInfo v => if v.safety == .unsafe then unsafeDecls := unsafeDecls.push c
      | _ => pure ()
    logInfo m!"SCAN {p} constants={total} theorems={thms} axiomDecls={axiomDecls.size} \
      sorryUsers={sorryUsers.size} nativeUsers={nativeUsers.size} \
      unsafe={unsafeDecls.size} unusualAxiomUsers={unusualUsers.size}"
    for c in axiomDecls do logInfo m!"  AXIOM-DECL {c}"
    for c in unsafeDecls do logInfo m!"  UNSAFE {c}"
    for c in sorryUsers do logInfo m!"  SORRY {c}"
    for c in nativeUsers do logInfo m!"  NATIVE {c}"
    for (c, axs) in unusualUsers do logInfo m!"  UNUSUAL {c} -> {axs}"

/-- Scan every constant **declared in a module** whose name starts with `pre`,
regardless of the namespace it is declared in. -/
syntax (name := auditModScanCmd) "#audit_mod_scan " ident : command

elab_rules : command
  | `(#audit_mod_scan $pre:ident) => do
    let env ← getEnv
    let p := pre.getId
    let modNames := env.header.moduleNames
    let isTarget (c : Name) : Bool :=
      match env.getModuleIdxFor? c with
      | some idx => if h : idx.toNat < modNames.size then
          p.isPrefixOf modNames[idx.toNat] else false
      | none => true  -- declared in the module being elaborated
    let mut total : Nat := 0
    let mut thms : Nat := 0
    let mut axiomDecls : Array Name := #[]
    let mut sorryUsers : Array Name := #[]
    let mut nativeUsers : Array Name := #[]
    let mut unusualUsers : Array (Name × List String) := #[]
    let mut unsafeDecls : Array Name := #[]
    let mut mods : NameSet := {}
    for (c, ci) in env.constants.toList do
      if !isTarget c then continue
      total := total + 1
      if let some idx := env.getModuleIdxFor? c then
        if h : idx.toNat < modNames.size then mods := mods.insert modNames[idx.toNat]
      match ci with
      | .thmInfo _ =>
        thms := thms + 1
        let axs ← Lean.collectAxioms c
        if axs.any isSorryAxiom then sorryUsers := sorryUsers.push c
        if axs.any isNativeAxiom then nativeUsers := nativeUsers.push c
        let unusual := (axs.filter fun a => !stdAxioms.contains a).toList.map toString
        if !unusual.isEmpty then unusualUsers := unusualUsers.push (c, unusual)
      | .axiomInfo _ => axiomDecls := axiomDecls.push c
      | .defnInfo v => if v.safety == .unsafe then unsafeDecls := unsafeDecls.push c
      | _ => pure ()
    logInfo m!"MODSCAN {p} modules={mods.toArray.size} constants={total} theorems={thms} \
      axiomDecls={axiomDecls.size} sorryUsers={sorryUsers.size} nativeUsers={nativeUsers.size} \
      unsafe={unsafeDecls.size} unusualAxiomUsers={unusualUsers.size}"
    for c in axiomDecls do logInfo m!"  AXIOM-DECL {c}"
    for c in unsafeDecls do logInfo m!"  UNSAFE {c}"
    for c in sorryUsers do logInfo m!"  SORRY {c}"
    for c in nativeUsers do logInfo m!"  NATIVE {c}"
    for (c, axs) in unusualUsers do logInfo m!"  UNUSUAL {c} -> {axs}"
