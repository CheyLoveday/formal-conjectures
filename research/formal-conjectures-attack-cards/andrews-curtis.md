# Andrews–Curtis · Fixed-rank move correspondence

## Run directive

**Catalogue declaration** · `AndrewsCurtis.andrews_curtis_conjecture` at `339eb89`.

1. **Lead.** Pin the catalogue and ac-code declarations and their Lean versions. Freeze the family $m\ge1$ at rank two and finite control cases $m=1,2$. Identify each control by the rank, $m$, and the ordered interpreted source tuple. Put these bindings in `source-lock.json`.
2. **Producer.** Write `correspondence.md` with the three constructor matches, closure induction and catalogue-form family endpoint. Emit `word-traces.json` for $m=1,2$ using the pinned signed-word inputs and move schedule. The two schedules have lengths $13$ and $15$, and both ordered targets are `([1],[2])`. A self-multiplication attempt must fail the distinct-index guard. A noncommuting input with first relator $x$ and second $y$ must distinguish $xy$ from $yx$.
3. **Independent check.** Recompute reduced words and every affected relator at each step, compare both endpoints in order, and read the proposed closure proof against the exact source relation. Return `review.md` with the first mismatch or the matched constructors and traces. Stop at the family correspondence. If a selected Lean profile is available, retain its receipt separately. Finite traces certify only their named parameters.

For a local round, set `ATTACK_WORK` to the scratch directory for `ac-fin2`. Select the reviewed finite inputs, checker and outputs in its `Mathfile.yaml` with their byte counts and digests. Run the problem-specific checker separately. The following commands preview and package the selected records.

```sh
(
  set -e
  : "${ATTACK_WORK:?Set ATTACK_WORK to the selected scratch directory}"
  selected="$ATTACK_WORK/Mathfile.yaml"
  output="$ATTACK_WORK/packet"
  snakemath --mathfile "$selected" validate
  snakemath --mathfile "$selected" plan
  snakemath --mathfile "$selected" run --dry-run --directory "$output"
  snakemath --mathfile "$selected" run --directory "$output" > "$ATTACK_WORK/packaging.json"
  packet_dir=$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["directory"])' "$ATTACK_WORK/packaging.json")
  snakemath --mathfile "$selected" packet verify "$packet_dir/research.zip"
)
```

Retain `plan.json`, `assessment.json` and the verified `research.zip` with the named outputs and source revision. If a source or required check is unavailable, return the exact blocker and completed coverage.

## Closure target

For every natural rank $n$ and every ordered $n$-tuple $r$ in the rank-$n$ free group, normal generation must imply equivalence to the ordered standard basis. The catalogue uses `Relation.EqvGen Move`, with inversion, right multiplication by a distinct relator, interchange, and arbitrary single-relator conjugation. A disproof needs a normally generating tuple and proof that no finite sequence in this fixed-rank relation connects it to the basis. [Lean statement and moves](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/Wikipedia/AndrewsCurtis.lean#L38-L79)

## Existing work and first gap

The ac-code construction establishes `fin2_reachable_ge_one` for every $m\ge1$, and its local compilation checked the ordered terminal words `([1], [2])`. Its `AC.Reachable` uses the reflexive transitive closure of inversion, right multiplication and conjugation on the same free group. The catalogue presents the equivalence closure and also has interchange as a constructor. The first task is to certify the implication from the ac-code relation to the catalogue relation on the exact family and endpoints. The retained ac-code record lists independent semantic review as pending. [Family proof and receipt](https://github.com/CheyLoveday/ac-code/blob/57a1da5ec8050ca84082e528b4d6dd55c1b540ca/formal/acc/docs/W3_FIN2_COMPLETION.md) · [ac-code move definitions](https://github.com/CheyLoveday/ac-code/blob/57a1da5ec8050ca84082e528b4d6dd55c1b540ca/formal/acc/src/AndrewsCurtisLean/Defs.lean#L21-L56)

## First attack

Prepare a Lean correspondence plan for the single rank-two family `fin2Initial m`. Both tuple types are already `Fin 2 → FreeGroup (Fin 2)` before considering toolchain compatibility. Reuse `AC.Checker.rel` for the signed-word input and check generator signs and index conventions at that interface. Write one proposed bridge per ac-code step constructor and one induction on the source `ReflTransGen` sequence. Compose the bridge with `fin2_reachable_ge_one` and check that `AC.standard 2` becomes `standardRelators 2` in the same order. The output target is a family theorem in catalogue terms for all $m\ge1$.

The first round is bounded by the three source constructors, the closure induction and the one family application. A general translation from presented-group triviality to catalogue normal generation is an additional obligation if a later argument needs both problem statements. The selected positive family already supplies a route to the basis.

### Strategy to test

**Test the move bridge before importing the family.** State the reusable implication at arbitrary fixed rank as $\mathrm{AC.Step}(r,s)\Rightarrow\mathrm{AndrewsCurtis.Move}(r,s)$. Case-split on the source move. Both definitions use the same updated coordinate, multiplication order and conjugate $w\,r_i\,w^{-1}$. Then map each source edge into the generated equivalence and compose along the forward path. The empty path must produce reflexivity, and a one-step conjugation by a distinct generator must preserve the untouched relator. If the two projects cannot elaborate together, identify the first incompatible dependency. The finite traces can still check word conventions. A successful one-way bridge transfers the family without deriving swaps or the converse relation.

## Intermediate checks

1. **Established source family.** At the pinned ac-code revision, `FormalResearch.fin2_reachable_ge_one` proves `AC.Reachable (rel (fin2Initial m)) (AC.standard 2)` for every $m\ge1$. The retained source records the `m=1` base and the symbolic branch separately. [Theorem body](https://github.com/CheyLoveday/ac-code/blob/57a1da5ec8050ca84082e528b4d6dd55c1b540ca/formal/acc/src/Research/Constructive/FinalCompletion.lean#L35-L49)
2. **Transport to check.** For the same rank and endpoints, match `AC.Step.inv`, `mulRight` and `conj` to the corresponding catalogue constructors. Check common Lean imports and definitional equality of the tuple types. Then use the reflexivity and transitivity constructors in `EqvGen` to transport a source path.
3. **Open implication.** If the bridge checks, substituting the family theorem supplies the ordered rank-two family in the catalogue relation. A proof spanning every normally generating tuple still needs a general argument. Any future disproof would need all catalogue moves, including swaps and the equivalence closure.

## Controls and decision

- **Positive.** Translate the exact $m=1$ route and check its ordered end words against a direct reduced-word trace. Use $m=2$ to exercise the first symbolic repeated block.
- **Adverse.** Try to encode multiplication of a relator by itself. The distinct-index premise must reject it. Also exercise a noncommuting pair so a mistaken left multiplication is visible at the first mismatched word.
- **Decision.** A successful bridge supplies the retained rank-two family in the catalogue's semantics. A failed constructor or endpoint comparison localizes the transport error. An inconclusive formal check leaves the local family and its upstream correspondence at their respective assurance levels.

## Using ODskills and SnakeMath

Use `audit-lean-correspondence` to produce a constructor-and-endpoint table from the pinned source declaration bodies, then `discover-mathlib` for the exact closure API at the selected toolchain. A custom finite word-trace checker can take the $m=1,2$ signed traces and emit every ordered update and mismatch. SnakeMath can bind those traces, its checker and output as finite evidence in a validated campaign packet. To check the universally quantified family, elaborate the transported theorem at the pinned toolchain and retain its statement, axiom report and any replay receipt as separate evidence. [Signed-word endpoint interface](https://github.com/CheyLoveday/ac-code/blob/57a1da5ec8050ca84082e528b4d6dd55c1b540ca/formal/acc/src/AndrewsCurtisLean/Checker.lean#L151-L178) · [ODskills methods](https://github.com/CheyLoveday/odskills-public/tree/6b9dbaa762a27e889798e5a7deefa27144c95f3d/skills) · [SnakeMath campaign guidance](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return the constructor table, exact proposed theorem type, dependency and receipt locators, and the first failed or unchecked premise. Any subsequent Lean replay needs the selected source revisions. A route to the arbitrary-rank target still needs a reduction or invariant covering every normally generating tuple.
