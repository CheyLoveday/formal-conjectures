import Mathlib

/-!
# A343099 H3: bounded modular cover, source-only candidate
Independent reconstruction; no external analytic imports. Each concrete mask,
seed list, high branch and low block has a kernel `decide` proof obligation.
The ordinary proof of coverage does not trust the external generator.
Lean/Lake unavailable in authoring runtime: UNCOMPILED.
-/
namespace A343099H3

def Support (d : ℕ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3

def NoSmallSplit (d : ℕ) : Prop :=
  ∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
    ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0

def cores : Finset ℕ := {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

def H3 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    Support d → NoSmallSplit d → d ∈ cores

abbrev Rule := ℕ × ℕ

private def allowed (R : Rule) (n : ℕ) : Bool :=
  R.2.testBit (n % R.1)

-- LP1: a false mask bit must have a genuine arithmetic exclusion witness.
-- The direction is intentionally one-sided; no assumption about generator correctness.
private def ValidRule (R : Rule) : Prop :=
  Nat.Prime R.1 ∧ R.1 % 2 = 1 ∧ R.1 ≤ 83 ∧
  ∀ r : Fin R.1, R.2.testBit r.val = false →
    (r.val = 0 ∧ R.1 % 8 ≠ 1 ∧ R.1 % 8 ≠ 3) ∨
    (∃ t : Fin R.1, 0 < t.val ∧ (t.val^2 + r.val) % R.1 = 0)

private def rules : List Rule := [
  (3, 3), (5, 12), (7, 22), (11, 571), (13, 2532), (17, 23785), (19, 199411), (23, 340830), 
  (29, 204397836), (31, 303908790), (37, 41370444132), (41, 328519579849), (43, 3678700564051), 
  (47, 4626135339998), (53, 3697175711994156), (59, 156326468341437115), (61, 642916798280633796), 
  (67, 61808106872519771731), (71, 20052041432995567486), (73, 384875580742593342625), 
  (79, 89932533647391829339958), (83, 2911111237809585785085595) ]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_3 : ValidRule (3, 3) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_5 : ValidRule (5, 12) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_7 : ValidRule (7, 22) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_11 : ValidRule (11, 571) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_13 : ValidRule (13, 2532) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_17 : ValidRule (17, 23785) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_19 : ValidRule (19, 199411) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_23 : ValidRule (23, 340830) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_29 : ValidRule (29, 204397836) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_31 : ValidRule (31, 303908790) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_37 : ValidRule (37, 41370444132) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_41 : ValidRule (41, 328519579849) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_43 : ValidRule (43, 3678700564051) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_47 : ValidRule (47, 4626135339998) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_53 : ValidRule (53, 3697175711994156) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_59 : ValidRule (59, 156326468341437115) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_61 : ValidRule (61, 642916798280633796) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_67 : ValidRule (67, 61808106872519771731) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_71 : ValidRule (71, 20052041432995567486) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_73 : ValidRule (73, 384875580742593342625) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_79 : ValidRule (79, 89932533647391829339958) := by
  unfold ValidRule
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem valid_83 : ValidRule (83, 2911111237809585785085595) := by
  unfold ValidRule
  decide

private theorem valid_rules (R : Rule) (hR : R ∈ rules) : ValidRule R := by
  simp only [rules, List.mem_cons, List.not_mem_nil, or_false] at hR
  rcases hR with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact valid_3
  · exact valid_5
  · exact valid_7
  · exact valid_11
  · exact valid_13
  · exact valid_17
  · exact valid_19
  · exact valid_23
  · exact valid_29
  · exact valid_31
  · exact valid_37
  · exact valid_41
  · exact valid_43
  · exact valid_47
  · exact valid_53
  · exact valid_59
  · exact valid_61
  · exact valid_67
  · exact valid_71
  · exact valid_73
  · exact valid_79
  · exact valid_83

-- LP1.2: local mask exclusion is sound for the literal H3 hypotheses.
private theorem allowed_of {R : Rule} {n : ℕ}
    (hv : ValidRule R) (hs : Support n) (hn : NoSmallSplit n)
    (hlarge : 4 * R.1^2 < n) : allowed R n = true := by
  rcases hv with ⟨hp, ho, _, hm⟩
  cases hb : allowed R n with
  | true => rfl
  | false =>
    exfalso
    let r : Fin R.1 := ⟨n % R.1, Nat.mod_lt _ hp.pos⟩
    have hb' : R.2.testBit r.val = false := hb
    rcases hm r hb' with ⟨hz, h1, h3⟩ | ⟨t, ht, he⟩
    · have hdiv : R.1 ∣ n := Nat.dvd_of_mod_eq_zero hz
      exact (hs R.1 hp hdiv).elim h1 h3
    · have hroot : (t.val^2 + n) % R.1 = 0 := by
        change (t.val^2 + n % R.1) % R.1 = 0 at he
        simpa only [Nat.add_mod_mod] using he
      exact hn R.1 hp ho hlarge t.val ht t.isLt hroot

private def lowPass (R : Rule) (n : ℕ) : Bool :=
  decide (n % R.1 ≠ 0 ∨ R.1 % 8 = 1 ∨ R.1 % 8 = 3) &&
    (decide (n ≤ 4 * R.1^2) || allowed R n)

private theorem lowPass_of {R : Rule} {n : ℕ}
    (hv : ValidRule R) (hs : Support n) (hn : NoSmallSplit n) :
    lowPass R n = true := by
  have hsup : n % R.1 ≠ 0 ∨ R.1 % 8 = 1 ∨ R.1 % 8 = 3 := by
    by_cases hz : n % R.1 = 0
    · exact Or.inr (hs R.1 hv.1 (Nat.dvd_of_mod_eq_zero hz))
    · exact Or.inl hz
  by_cases h : n ≤ 4 * R.1^2
  · simp [lowPass, hsup, h]
  · have hlarge : 4 * R.1^2 < n := by omega
    simp [lowPass, hsup, h, allowed_of hv hs hn hlarge]

private theorem allowed_high {n : ℕ} (hlo : 27557 ≤ n)
    (hs : Support n) (hn : NoSmallSplit n) (R : Rule) (hR : R ∈ rules) :
    allowed R n = true := by
  have hv := valid_rules R hR
  have hq : R.1 ≤ 83 := hv.2.2.1
  have hsq : R.1^2 ≤ 83^2 := Nat.pow_le_pow_left hq 2
  exact allowed_of hv hs hn (by omega)

-- LP2: direct low interval, partitioned into 27 blocks of 128 indices.
private def lowCheck (i : ℕ) : Bool :=
  let n := 8*i+3
  decide (n % 9 = 0) || !(rules.all (fun R => lowPass R n)) || decide (n ∈ cores)

private def lowBlock (b : ℕ) : Bool :=
  (List.range 128).all (fun j => lowCheck (128*b+j))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_0 : lowBlock 0 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_1 : lowBlock 1 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_2 : lowBlock 2 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_3 : lowBlock 3 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_4 : lowBlock 4 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_5 : lowBlock 5 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_6 : lowBlock 6 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_7 : lowBlock 7 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_8 : lowBlock 8 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_9 : lowBlock 9 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_10 : lowBlock 10 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_11 : lowBlock 11 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_12 : lowBlock 12 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_13 : lowBlock 13 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_14 : lowBlock 14 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_15 : lowBlock 15 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_16 : lowBlock 16 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_17 : lowBlock 17 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_18 : lowBlock 18 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_19 : lowBlock 19 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_20 : lowBlock 20 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_21 : lowBlock 21 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_22 : lowBlock 22 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_23 : lowBlock 23 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_24 : lowBlock 24 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_25 : lowBlock 25 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem low_26 : lowBlock 26 = true := by
  decide

private theorem low_all : (List.range 27).all lowBlock = true := by
  rw [show List.range 27 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] by decide]
  simp only [List.all_cons, List.all_nil, Bool.true_and,
    low_0, low_1, low_2, low_3, low_4, low_5, low_6, low_7, low_8, low_9, low_10, low_11, low_12, 
    low_13, low_14, low_15, low_16, low_17, low_18, low_19, low_20, low_21, low_22, low_23, low_24, 
    low_25, low_26 ]

private theorem low_case (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : d < 27557) (hs : Support d) (hn : NoSmallSplit d) : d ∈ cores := by
  let i := d / 8
  let b := i / 128
  let j := i % 128
  have hd : d = 8*i+3 := by omega
  have hb : b < 27 := by omega
  have hj : j < 128 := Nat.mod_lt _ (by decide)
  have hi : 128*b+j = i := by omega
  have hblock : lowBlock b = true :=
    List.all_eq_true.mp low_all b (List.mem_range.mpr hb)
  unfold lowBlock at hblock
  have hcheck : lowCheck (128*b+j) = true :=
    List.all_eq_true.mp hblock j (List.mem_range.mpr hj)
  rw [hi] at hcheck
  have hall : rules.all (fun R => lowPass R d) = true := by
    apply List.all_eq_true.mpr
    intro R hR
    exact lowPass_of (valid_rules R hR) hs hn
  have hnine : d % 9 ≠ 0 := fun h => hd9 (Nat.dvd_of_mod_eq_zero h)
  have hcheck' : (decide (d % 9 = 0) ||
      !(rules.all (fun R => lowPass R d)) || decide (d ∈ cores)) = true := by
    unfold lowCheck at hcheck
    rw [← hd] at hcheck
    exact hcheck
  simpa [hnine, hall] using hcheck'

-- LP3: base residue modulus 27720 = 8*9*5*7*11.
private def seedOK (a : ℕ) : Bool :=
  decide (a % 9 ≠ 0) && allowed (3, 3) a && allowed (5, 12) a &&
    allowed (7, 22) a && allowed (11, 571) a

private def seeds : List ℕ :=
  ((List.range 3465).map (fun i => 8*i+3)).filter seedOK

private theorem allowed_mod (R : Rule) (d M : ℕ) (h : R.1 ∣ M) :
    allowed R (d % M) = allowed R d := by
  unfold allowed
  rw [Nat.mod_mod_of_dvd d h]

private theorem seed_sound (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : 27557 ≤ d) (hs : Support d) (hn : NoSmallSplit d) :
    d % 27720 ∈ seeds := by
  let a := d % 27720
  have hab : a < 27720 := Nat.mod_lt _ (by decide)
  have ha8 : a % 8 = 3 := by
    dsimp [a]
    rw [Nat.mod_mod_of_dvd d (by decide : 8 ∣ 27720), hd8]
  have ha9 : a % 9 ≠ 0 := by
    intro hz
    have h : d % 9 = 0 := by
      change (d % 27720) % 9 = 0 at hz
      simpa only [Nat.mod_mod_of_dvd d (by decide : 9 ∣ 27720)] using hz
    exact hd9 (Nat.dvd_of_mod_eq_zero h)
  have ha3 : allowed (3,3) a = true := by
    change allowed (3,3) (d % 27720) = true
    rw [allowed_mod (3,3) d 27720 (by decide)]
    exact allowed_high hlo hs hn _ (by decide)
  have ha5 : allowed (5,12) a = true := by
    change allowed (5,12) (d % 27720) = true
    rw [allowed_mod (5,12) d 27720 (by decide)]
    exact allowed_high hlo hs hn _ (by decide)
  have ha7 : allowed (7,22) a = true := by
    change allowed (7,22) (d % 27720) = true
    rw [allowed_mod (7,22) d 27720 (by decide)]
    exact allowed_high hlo hs hn _ (by decide)
  have ha11 : allowed (11,571) a = true := by
    change allowed (11,571) (d % 27720) = true
    rw [allowed_mod (11,571) d 27720 (by decide)]
    exact allowed_high hlo hs hn _ (by decide)
  change a ∈ seeds
  unfold seeds
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_map.mpr
    refine ⟨a/8, List.mem_range.mpr (by omega), ?_⟩
    omega
  · simp [seedOK, ha9, ha3, ha5, ha7, ha11]

-- LP4: cover a progression by all q digits of its quotient. No CRT
-- existence theorem or injectivity assumption is needed for soundness.
private theorem lift_eq (m q a k : ℕ) :
    a + m*k = (a + m*(k%q)) + (m*q)*(k/q) := by
  calc
    a+m*k = a+m*(k%q+q*(k/q)) :=
      congrArg (fun x => a+m*x) (Nat.mod_add_div k q).symm
    _ = _ := by ring

private theorem lift_residue (m q a k : ℕ) :
    (a+m*k)%q = (a+m*(k%q))%q := by
  calc
    (a+m*k)%q = ((a+m*(k%q)) + (m*q)*(k/q))%q :=
      congrArg (fun x => x%q) (lift_eq m q a k)
    _ = (a+m*(k%q))%q := by
      rw [show (m*q)*(k/q) = q*(m*(k/q)) by ring,
          Nat.add_mul_mod_self_left]

private def sweep (R : Rule) (m a : ℕ) (next : ℕ → Bool) : Bool :=
  (List.range R.1).all (fun j =>
    !allowed R (a+m*j) || next (a+m*j))

private theorem sweep_sound (R : Rule) (m a k : ℕ) (next : ℕ → Bool)
    (hp : 0 < R.1) (h : sweep R m a next = true)
    (ha : allowed R (a+m*k) = true) : next (a+m*(k%R.1)) = true := by
  unfold sweep at h
  have hpass := List.all_eq_true.mp h (k%R.1)
    (List.mem_range.mpr (Nat.mod_lt _ hp))
  have hnew : allowed R (a+m*(k%R.1)) = true := by
    unfold allowed at ha ⊢
    rw [← lift_residue m R.1 a k]
    exact ha
  simpa [hnew] using hpass

private def tailRules : List Rule := rules.drop 7
private def highEnd (u : ℕ) : Bool :=
  decide (u < 27557 ∨ 100000000 ≤ u) ||
    !(tailRules.all (fun R => allowed R u))
private def high19 (c : ℕ) : Bool := sweep (19,199411) 6126120 c highEnd
private def high17 (b : ℕ) : Bool := sweep (17,23785) 360360 b high19
private def high13 (a : ℕ) : Bool := sweep (13,2532) 27720 a high17

private def seedLiterals : List ℕ := [
  67, 163, 267, 627, 883, 907, 1243, 1387, 1507, 1563, 1747, 1947, 2083, 2227, 2347, 2563, 2643, 
  2787, 3067, 3147, 3243, 3403, 3523, 3763, 3963, 4027, 4323, 4467, 4587, 4603, 4827, 4867, 5083, 
  5107, 5163, 5203, 5307, 5443, 5707, 5923, 6043, 6427, 6483, 6603, 6763, 6787, 6843, 7107, 7627, 
  7683, 7723, 8107, 8187, 8283, 8563, 8787, 8803, 8947, 9003, 9067, 9123, 9307, 9403, 9507, 9843, 
  9867, 10123, 10147, 10483, 10627, 10707, 10747, 10803, 10987, 11323, 11467, 11587, 11643, 11803, 
  11883, 12027, 12147, 12307, 12387, 12643, 12763, 13003, 13227, 13267, 13827, 13843, 14107, 14323, 
  14347, 14403, 14443, 14547, 14667, 14683, 14883, 14947, 15163, 15283, 15387, 15667, 15843, 16003, 
  16027, 16347, 16867, 16923, 16963, 17187, 17347, 17403, 17427, 17763, 17803, 18043, 18187, 18307, 
  18363, 18547, 18643, 19083, 19363, 19387, 19723, 19867, 19947, 19987, 20227, 20427, 20563, 20707, 
  20827, 20883, 21043, 21387, 21547, 21723, 21883, 22003, 22243, 22443, 22467, 22507, 22803, 22947, 
  23083, 23307, 23347, 23563, 23587, 23683, 23907, 23923, 24123, 24187, 24403, 24523, 24627, 24907, 
  24963, 25243, 25267, 25323, 26107, 26203, 26427, 26587, 26643, 26763, 27003, 27043, 27267, 27283, 
  27427, 27483, 27547 ]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem seeds_eq : seeds = seedLiterals := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_67 : high13 67 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_163 : high13 163 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_267 : high13 267 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_627 : high13 627 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_883 : high13 883 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_907 : high13 907 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1243 : high13 1243 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1387 : high13 1387 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1507 : high13 1507 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1563 : high13 1563 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1747 : high13 1747 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_1947 : high13 1947 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2083 : high13 2083 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2227 : high13 2227 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2347 : high13 2347 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2563 : high13 2563 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2643 : high13 2643 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_2787 : high13 2787 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3067 : high13 3067 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3147 : high13 3147 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3243 : high13 3243 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3403 : high13 3403 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3523 : high13 3523 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3763 : high13 3763 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_3963 : high13 3963 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4027 : high13 4027 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4323 : high13 4323 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4467 : high13 4467 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4587 : high13 4587 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4603 : high13 4603 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4827 : high13 4827 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_4867 : high13 4867 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5083 : high13 5083 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5107 : high13 5107 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5163 : high13 5163 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5203 : high13 5203 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5307 : high13 5307 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5443 : high13 5443 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5707 : high13 5707 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_5923 : high13 5923 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6043 : high13 6043 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6427 : high13 6427 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6483 : high13 6483 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6603 : high13 6603 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6763 : high13 6763 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6787 : high13 6787 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_6843 : high13 6843 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_7107 : high13 7107 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_7627 : high13 7627 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_7683 : high13 7683 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_7723 : high13 7723 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8107 : high13 8107 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8187 : high13 8187 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8283 : high13 8283 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8563 : high13 8563 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8787 : high13 8787 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8803 : high13 8803 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_8947 : high13 8947 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9003 : high13 9003 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9067 : high13 9067 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9123 : high13 9123 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9307 : high13 9307 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9403 : high13 9403 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9507 : high13 9507 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9843 : high13 9843 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_9867 : high13 9867 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10123 : high13 10123 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10147 : high13 10147 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10483 : high13 10483 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10627 : high13 10627 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10707 : high13 10707 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10747 : high13 10747 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10803 : high13 10803 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_10987 : high13 10987 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11323 : high13 11323 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11467 : high13 11467 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11587 : high13 11587 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11643 : high13 11643 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11803 : high13 11803 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_11883 : high13 11883 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12027 : high13 12027 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12147 : high13 12147 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12307 : high13 12307 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12387 : high13 12387 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12643 : high13 12643 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_12763 : high13 12763 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_13003 : high13 13003 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_13227 : high13 13227 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_13267 : high13 13267 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_13827 : high13 13827 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_13843 : high13 13843 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14107 : high13 14107 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14323 : high13 14323 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14347 : high13 14347 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14403 : high13 14403 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14443 : high13 14443 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14547 : high13 14547 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14667 : high13 14667 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14683 : high13 14683 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14883 : high13 14883 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_14947 : high13 14947 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_15163 : high13 15163 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_15283 : high13 15283 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_15387 : high13 15387 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_15667 : high13 15667 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_15843 : high13 15843 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16003 : high13 16003 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16027 : high13 16027 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16347 : high13 16347 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16867 : high13 16867 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16923 : high13 16923 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_16963 : high13 16963 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17187 : high13 17187 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17347 : high13 17347 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17403 : high13 17403 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17427 : high13 17427 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17763 : high13 17763 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_17803 : high13 17803 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18043 : high13 18043 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18187 : high13 18187 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18307 : high13 18307 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18363 : high13 18363 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18547 : high13 18547 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_18643 : high13 18643 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19083 : high13 19083 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19363 : high13 19363 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19387 : high13 19387 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19723 : high13 19723 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19867 : high13 19867 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19947 : high13 19947 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_19987 : high13 19987 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20227 : high13 20227 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20427 : high13 20427 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20563 : high13 20563 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20707 : high13 20707 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20827 : high13 20827 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_20883 : high13 20883 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_21043 : high13 21043 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_21387 : high13 21387 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_21547 : high13 21547 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_21723 : high13 21723 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_21883 : high13 21883 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22003 : high13 22003 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22243 : high13 22243 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22443 : high13 22443 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22467 : high13 22467 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22507 : high13 22507 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22803 : high13 22803 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_22947 : high13 22947 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23083 : high13 23083 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23307 : high13 23307 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23347 : high13 23347 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23563 : high13 23563 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23587 : high13 23587 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23683 : high13 23683 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23907 : high13 23907 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_23923 : high13 23923 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24123 : high13 24123 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24187 : high13 24187 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24403 : high13 24403 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24523 : high13 24523 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24627 : high13 24627 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24907 : high13 24907 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_24963 : high13 24963 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_25243 : high13 25243 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_25267 : high13 25267 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_25323 : high13 25323 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26107 : high13 26107 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26203 : high13 26203 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26427 : high13 26427 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26587 : high13 26587 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26643 : high13 26643 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_26763 : high13 26763 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27003 : high13 27003 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27043 : high13 27043 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27267 : high13 27267 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27283 : high13 27283 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27427 : high13 27427 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27483 : high13 27483 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_27547 : high13 27547 = true := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem high_all : seeds.all high13 = true := by
  rw [seeds_eq]
  unfold seedLiterals
  simp only [List.all_cons, List.all_nil, Bool.true_and,
    high_67, high_163, high_267, high_627, high_883, high_907, high_1243, high_1387, high_1507, 
    high_1563, high_1747, high_1947, high_2083, high_2227, high_2347, high_2563, high_2643, 
    high_2787, high_3067, high_3147, high_3243, high_3403, high_3523, high_3763, high_3963, 
    high_4027, high_4323, high_4467, high_4587, high_4603, high_4827, high_4867, high_5083, 
    high_5107, high_5163, high_5203, high_5307, high_5443, high_5707, high_5923, high_6043, 
    high_6427, high_6483, high_6603, high_6763, high_6787, high_6843, high_7107, high_7627, 
    high_7683, high_7723, high_8107, high_8187, high_8283, high_8563, high_8787, high_8803, 
    high_8947, high_9003, high_9067, high_9123, high_9307, high_9403, high_9507, high_9843, 
    high_9867, high_10123, high_10147, high_10483, high_10627, high_10707, high_10747, high_10803, 
    high_10987, high_11323, high_11467, high_11587, high_11643, high_11803, high_11883, high_12027, 
    high_12147, high_12307, high_12387, high_12643, high_12763, high_13003, high_13227, high_13267, 
    high_13827, high_13843, high_14107, high_14323, high_14347, high_14403, high_14443, high_14547, 
    high_14667, high_14683, high_14883, high_14947, high_15163, high_15283, high_15387, high_15667, 
    high_15843, high_16003, high_16027, high_16347, high_16867, high_16923, high_16963, high_17187, 
    high_17347, high_17403, high_17427, high_17763, high_17803, high_18043, high_18187, high_18307, 
    high_18363, high_18547, high_18643, high_19083, high_19363, high_19387, high_19723, high_19867, 
    high_19947, high_19987, high_20227, high_20427, high_20563, high_20707, high_20827, high_20883, 
    high_21043, high_21387, high_21547, high_21723, high_21883, high_22003, high_22243, high_22443, 
    high_22467, high_22507, high_22803, high_22947, high_23083, high_23307, high_23347, high_23563, 
    high_23587, high_23683, high_23907, high_23923, high_24123, high_24187, high_24403, high_24523, 
    high_24627, high_24907, high_24963, high_25243, high_25267, high_25323, high_26107, high_26203, 
    high_26427, high_26587, high_26643, high_26763, high_27003, high_27043, high_27267, high_27283, 
    high_27427, high_27483, high_27547 ]

-- LP5: use the actual quotient digits of d; terminal modulus exceeds B.
private theorem high_impossible (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : 27557 ≤ d) (hhi : d < 100000000) (hs : Support d)
    (hn : NoSmallSplit d) : False := by
  let a := d % 27720
  let k := d / 27720
  have h0 : d = a+27720*k := (Nat.mod_add_div d 27720).symm
  have hseed : a ∈ seeds := seed_sound d hd8 hd9 hlo hs hn
  have hcert : high13 a = true := List.all_eq_true.mp high_all a hseed
  have h13 : allowed (13,2532) d = true := allowed_high hlo hs hn _ (by decide)
  have h13' : allowed (13,2532) (a+27720*k) = true := h0 ▸ h13
  let b := a+27720*(k%13)
  let k1 := k/13
  have hc1 : high17 b = true :=
    sweep_sound (13,2532) 27720 a k high17 (by decide) hcert h13'
  have he1 : d = b+360360*k1 := h0.trans (lift_eq 27720 13 a k)
  have h17 : allowed (17,23785) d = true := allowed_high hlo hs hn _ (by decide)
  have h17' : allowed (17,23785) (b+360360*k1) = true := he1 ▸ h17
  let c := b+360360*(k1%17)
  let k2 := k1/17
  have hc2 : high19 c = true :=
    sweep_sound (17,23785) 360360 b k1 high19 (by decide) hc1 h17'
  have he2 : d = c+6126120*k2 := he1.trans (lift_eq 360360 17 b k1)
  have h19 : allowed (19,199411) d = true := allowed_high hlo hs hn _ (by decide)
  have h19' : allowed (19,199411) (c+6126120*k2) = true := he2 ▸ h19
  let u := c+6126120*(k2%19)
  let k3 := k2/19
  have hc3 : highEnd u = true :=
    sweep_sound (19,199411) 6126120 c k2 highEnd (by decide) hc2 h19'
  have he3 : d = u+116396280*k3 := he2.trans (lift_eq 6126120 19 c k2)
  have hzero : k3 = 0 := by omega
  have hud : u = d := by omega
  rw [hud] at hc3
  have ht : tailRules.all (fun R => allowed R d) = true := by
    apply List.all_eq_true.mpr
    intro R hr
    exact allowed_high hlo hs hn R (List.mem_of_mem_drop hr)
  have hbound : ¬ (d < 27557 ∨ 100000000 ≤ d) := by omega
  simp [highEnd, hbound, ht] at hc3

-- LP6: exact stronger theorem and original H3, without open premises.
theorem h3_stronger (d : ℕ) (hd9 : ¬ 9 ∣ d) (hd8 : d % 8 = 3)
    (hhi : d < 100000000) (hs : Support d) (hn : NoSmallSplit d) :
    d ∈ cores := by
  by_cases hlo : d < 27557
  · exact low_case d hd8 hd9 hlo hs hn
  · exact False.elim (high_impossible d hd8 hd9 (by omega) hhi hs hn)

theorem h3 : H3 := by
  intro d hsf hd8 hhi hs hn
  have hd9 : ¬ 9 ∣ d := by
    intro h
    have hu : IsUnit (3 : ℕ) := hsf 3 (by simpa using h)
    have hunit := Nat.isUnit_iff.mp hu
    omega
  exact h3_stronger d hd9 hd8 hhi hs hn

-- Literal registered H3 target, independent of abbreviations.
theorem h3_exact :
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := h3

end A343099H3
