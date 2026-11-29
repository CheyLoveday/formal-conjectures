# Lean declaration inventory

Six supplied Lean source modules; headers reproduced without comments; lexical edges are hints, not elaborated dependencies. Private qualified names are surface names, not Lean internal mangled names.

Every theorem below has status `SOURCE_WRITTEN_UNCOMPILED` for the supplied archive bytes. User-reported Modal checks on separately repaired H2 bytes are recorded separately; they do not authenticate these files.

## sources/A343099_H3_next_handover/H3Certificate.lean

SHA-256 `dd80b8ebfc1da1e4191c31514923a23ec7d4125759a7846d6bc8edaca9daca67`; 266 declarations; 246 theorem/lemma declarations.

### A343099H3.Support

```lean
def Support (d : ℕ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3
```

### A343099H3.NoSmallSplit

```lean
def NoSmallSplit (d : ℕ) : Prop :=
  ∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
    ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0
```

### A343099H3.cores

```lean
def cores : Finset ℕ
```

### A343099H3.H3

```lean
def H3 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    Support d → NoSmallSplit d → d ∈ cores
```

### A343099H3.Rule

```lean
abbrev Rule
```

### A343099H3.allowed

```lean
private def allowed (R : Rule) (n : ℕ) : Bool
```

### A343099H3.ValidRule

```lean
private def ValidRule (R : Rule) : Prop :=
  Nat.Prime R.1 ∧ R.1 % 2 = 1 ∧ R.1 ≤ 83 ∧
  ∀ r : Fin R.1, R.2.testBit r.val = false →
    (r.val = 0 ∧ R.1 % 8 ≠ 1 ∧ R.1 % 8 ≠ 3) ∨
    (∃ t : Fin R.1, 0 < t.val ∧ (t.val^2 + r.val) % R.1 = 0)
```

### A343099H3.rules

```lean
private def rules : List Rule
```

### A343099H3.valid_3

```lean
private theorem valid_3 : ValidRule (3, 3)
```

### A343099H3.valid_5

```lean
private theorem valid_5 : ValidRule (5, 12)
```

### A343099H3.valid_7

```lean
private theorem valid_7 : ValidRule (7, 22)
```

### A343099H3.valid_11

```lean
private theorem valid_11 : ValidRule (11, 571)
```

### A343099H3.valid_13

```lean
private theorem valid_13 : ValidRule (13, 2532)
```

### A343099H3.valid_17

```lean
private theorem valid_17 : ValidRule (17, 23785)
```

### A343099H3.valid_19

```lean
private theorem valid_19 : ValidRule (19, 199411)
```

### A343099H3.valid_23

```lean
private theorem valid_23 : ValidRule (23, 340830)
```

### A343099H3.valid_29

```lean
private theorem valid_29 : ValidRule (29, 204397836)
```

### A343099H3.valid_31

```lean
private theorem valid_31 : ValidRule (31, 303908790)
```

### A343099H3.valid_37

```lean
private theorem valid_37 : ValidRule (37, 41370444132)
```

### A343099H3.valid_41

```lean
private theorem valid_41 : ValidRule (41, 328519579849)
```

### A343099H3.valid_43

```lean
private theorem valid_43 : ValidRule (43, 3678700564051)
```

### A343099H3.valid_47

```lean
private theorem valid_47 : ValidRule (47, 4626135339998)
```

### A343099H3.valid_53

```lean
private theorem valid_53 : ValidRule (53, 3697175711994156)
```

### A343099H3.valid_59

```lean
private theorem valid_59 : ValidRule (59, 156326468341437115)
```

### A343099H3.valid_61

```lean
private theorem valid_61 : ValidRule (61, 642916798280633796)
```

### A343099H3.valid_67

```lean
private theorem valid_67 : ValidRule (67, 61808106872519771731)
```

### A343099H3.valid_71

```lean
private theorem valid_71 : ValidRule (71, 20052041432995567486)
```

### A343099H3.valid_73

```lean
private theorem valid_73 : ValidRule (73, 384875580742593342625)
```

### A343099H3.valid_79

```lean
private theorem valid_79 : ValidRule (79, 89932533647391829339958)
```

### A343099H3.valid_83

```lean
private theorem valid_83 : ValidRule (83, 2911111237809585785085595)
```

### A343099H3.valid_rules

```lean
private theorem valid_rules (R : Rule) (hR : R ∈ rules) : ValidRule R
```

### A343099H3.allowed_of

```lean
private theorem allowed_of {R : Rule} {n : ℕ}
    (hv : ValidRule R) (hs : Support n) (hn : NoSmallSplit n)
    (hlarge : 4 * R.1^2 < n) : allowed R n = true
```

### A343099H3.lowPass

```lean
private def lowPass (R : Rule) (n : ℕ) : Bool
```

### A343099H3.lowPass_of

```lean
private theorem lowPass_of {R : Rule} {n : ℕ}
    (hv : ValidRule R) (hs : Support n) (hn : NoSmallSplit n) :
    lowPass R n = true
```

### A343099H3.allowed_high

```lean
private theorem allowed_high {n : ℕ} (hlo : 27557 ≤ n)
    (hs : Support n) (hn : NoSmallSplit n) (R : Rule) (hR : R ∈ rules) :
    allowed R n = true
```

### A343099H3.lowCheck

```lean
private def lowCheck (i : ℕ) : Bool
```

### A343099H3.lowBlock

```lean
private def lowBlock (b : ℕ) : Bool
```

### A343099H3.low_0

```lean
private theorem low_0 : lowBlock 0 = true
```

### A343099H3.low_1

```lean
private theorem low_1 : lowBlock 1 = true
```

### A343099H3.low_2

```lean
private theorem low_2 : lowBlock 2 = true
```

### A343099H3.low_3

```lean
private theorem low_3 : lowBlock 3 = true
```

### A343099H3.low_4

```lean
private theorem low_4 : lowBlock 4 = true
```

### A343099H3.low_5

```lean
private theorem low_5 : lowBlock 5 = true
```

### A343099H3.low_6

```lean
private theorem low_6 : lowBlock 6 = true
```

### A343099H3.low_7

```lean
private theorem low_7 : lowBlock 7 = true
```

### A343099H3.low_8

```lean
private theorem low_8 : lowBlock 8 = true
```

### A343099H3.low_9

```lean
private theorem low_9 : lowBlock 9 = true
```

### A343099H3.low_10

```lean
private theorem low_10 : lowBlock 10 = true
```

### A343099H3.low_11

```lean
private theorem low_11 : lowBlock 11 = true
```

### A343099H3.low_12

```lean
private theorem low_12 : lowBlock 12 = true
```

### A343099H3.low_13

```lean
private theorem low_13 : lowBlock 13 = true
```

### A343099H3.low_14

```lean
private theorem low_14 : lowBlock 14 = true
```

### A343099H3.low_15

```lean
private theorem low_15 : lowBlock 15 = true
```

### A343099H3.low_16

```lean
private theorem low_16 : lowBlock 16 = true
```

### A343099H3.low_17

```lean
private theorem low_17 : lowBlock 17 = true
```

### A343099H3.low_18

```lean
private theorem low_18 : lowBlock 18 = true
```

### A343099H3.low_19

```lean
private theorem low_19 : lowBlock 19 = true
```

### A343099H3.low_20

```lean
private theorem low_20 : lowBlock 20 = true
```

### A343099H3.low_21

```lean
private theorem low_21 : lowBlock 21 = true
```

### A343099H3.low_22

```lean
private theorem low_22 : lowBlock 22 = true
```

### A343099H3.low_23

```lean
private theorem low_23 : lowBlock 23 = true
```

### A343099H3.low_24

```lean
private theorem low_24 : lowBlock 24 = true
```

### A343099H3.low_25

```lean
private theorem low_25 : lowBlock 25 = true
```

### A343099H3.low_26

```lean
private theorem low_26 : lowBlock 26 = true
```

### A343099H3.low_all

```lean
private theorem low_all : (List.range 27).all lowBlock = true
```

### A343099H3.low_case

```lean
private theorem low_case (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : d < 27557) (hs : Support d) (hn : NoSmallSplit d) : d ∈ cores
```

### A343099H3.seedOK

```lean
private def seedOK (a : ℕ) : Bool
```

### A343099H3.seeds

```lean
private def seeds : List ℕ
```

### A343099H3.allowed_mod

```lean
private theorem allowed_mod (R : Rule) (d M : ℕ) (h : R.1 ∣ M) :
    allowed R (d % M) = allowed R d
```

### A343099H3.seed_sound

```lean
private theorem seed_sound (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : 27557 ≤ d) (hs : Support d) (hn : NoSmallSplit d) :
    d % 27720 ∈ seeds
```

### A343099H3.lift_eq

```lean
private theorem lift_eq (m q a k : ℕ) :
    a + m*k = (a + m*(k%q)) + (m*q)*(k/q)
```

### A343099H3.lift_residue

```lean
private theorem lift_residue (m q a k : ℕ) :
    (a+m*k)%q = (a+m*(k%q))%q
```

### A343099H3.sweep

```lean
private def sweep (R : Rule) (m a : ℕ) (next : ℕ → Bool) : Bool
```

### A343099H3.sweep_sound

```lean
private theorem sweep_sound (R : Rule) (m a k : ℕ) (next : ℕ → Bool)
    (hp : 0 < R.1) (h : sweep R m a next = true)
    (ha : allowed R (a+m*k) = true) : next (a+m*(k%R.1)) = true
```

### A343099H3.tailRules

```lean
private def tailRules : List Rule
```

### A343099H3.highEnd

```lean
private def highEnd (u : ℕ) : Bool
```

### A343099H3.high19

```lean
private def high19 (c : ℕ) : Bool
```

### A343099H3.high17

```lean
private def high17 (b : ℕ) : Bool
```

### A343099H3.high13

```lean
private def high13 (a : ℕ) : Bool
```

### A343099H3.seedLiterals

```lean
private def seedLiterals : List ℕ
```

### A343099H3.seeds_eq

```lean
private theorem seeds_eq : seeds = seedLiterals
```

### A343099H3.high_67

```lean
private theorem high_67 : high13 67 = true
```

### A343099H3.high_163

```lean
private theorem high_163 : high13 163 = true
```

### A343099H3.high_267

```lean
private theorem high_267 : high13 267 = true
```

### A343099H3.high_627

```lean
private theorem high_627 : high13 627 = true
```

### A343099H3.high_883

```lean
private theorem high_883 : high13 883 = true
```

### A343099H3.high_907

```lean
private theorem high_907 : high13 907 = true
```

### A343099H3.high_1243

```lean
private theorem high_1243 : high13 1243 = true
```

### A343099H3.high_1387

```lean
private theorem high_1387 : high13 1387 = true
```

### A343099H3.high_1507

```lean
private theorem high_1507 : high13 1507 = true
```

### A343099H3.high_1563

```lean
private theorem high_1563 : high13 1563 = true
```

### A343099H3.high_1747

```lean
private theorem high_1747 : high13 1747 = true
```

### A343099H3.high_1947

```lean
private theorem high_1947 : high13 1947 = true
```

### A343099H3.high_2083

```lean
private theorem high_2083 : high13 2083 = true
```

### A343099H3.high_2227

```lean
private theorem high_2227 : high13 2227 = true
```

### A343099H3.high_2347

```lean
private theorem high_2347 : high13 2347 = true
```

### A343099H3.high_2563

```lean
private theorem high_2563 : high13 2563 = true
```

### A343099H3.high_2643

```lean
private theorem high_2643 : high13 2643 = true
```

### A343099H3.high_2787

```lean
private theorem high_2787 : high13 2787 = true
```

### A343099H3.high_3067

```lean
private theorem high_3067 : high13 3067 = true
```

### A343099H3.high_3147

```lean
private theorem high_3147 : high13 3147 = true
```

### A343099H3.high_3243

```lean
private theorem high_3243 : high13 3243 = true
```

### A343099H3.high_3403

```lean
private theorem high_3403 : high13 3403 = true
```

### A343099H3.high_3523

```lean
private theorem high_3523 : high13 3523 = true
```

### A343099H3.high_3763

```lean
private theorem high_3763 : high13 3763 = true
```

### A343099H3.high_3963

```lean
private theorem high_3963 : high13 3963 = true
```

### A343099H3.high_4027

```lean
private theorem high_4027 : high13 4027 = true
```

### A343099H3.high_4323

```lean
private theorem high_4323 : high13 4323 = true
```

### A343099H3.high_4467

```lean
private theorem high_4467 : high13 4467 = true
```

### A343099H3.high_4587

```lean
private theorem high_4587 : high13 4587 = true
```

### A343099H3.high_4603

```lean
private theorem high_4603 : high13 4603 = true
```

### A343099H3.high_4827

```lean
private theorem high_4827 : high13 4827 = true
```

### A343099H3.high_4867

```lean
private theorem high_4867 : high13 4867 = true
```

### A343099H3.high_5083

```lean
private theorem high_5083 : high13 5083 = true
```

### A343099H3.high_5107

```lean
private theorem high_5107 : high13 5107 = true
```

### A343099H3.high_5163

```lean
private theorem high_5163 : high13 5163 = true
```

### A343099H3.high_5203

```lean
private theorem high_5203 : high13 5203 = true
```

### A343099H3.high_5307

```lean
private theorem high_5307 : high13 5307 = true
```

### A343099H3.high_5443

```lean
private theorem high_5443 : high13 5443 = true
```

### A343099H3.high_5707

```lean
private theorem high_5707 : high13 5707 = true
```

### A343099H3.high_5923

```lean
private theorem high_5923 : high13 5923 = true
```

### A343099H3.high_6043

```lean
private theorem high_6043 : high13 6043 = true
```

### A343099H3.high_6427

```lean
private theorem high_6427 : high13 6427 = true
```

### A343099H3.high_6483

```lean
private theorem high_6483 : high13 6483 = true
```

### A343099H3.high_6603

```lean
private theorem high_6603 : high13 6603 = true
```

### A343099H3.high_6763

```lean
private theorem high_6763 : high13 6763 = true
```

### A343099H3.high_6787

```lean
private theorem high_6787 : high13 6787 = true
```

### A343099H3.high_6843

```lean
private theorem high_6843 : high13 6843 = true
```

### A343099H3.high_7107

```lean
private theorem high_7107 : high13 7107 = true
```

### A343099H3.high_7627

```lean
private theorem high_7627 : high13 7627 = true
```

### A343099H3.high_7683

```lean
private theorem high_7683 : high13 7683 = true
```

### A343099H3.high_7723

```lean
private theorem high_7723 : high13 7723 = true
```

### A343099H3.high_8107

```lean
private theorem high_8107 : high13 8107 = true
```

### A343099H3.high_8187

```lean
private theorem high_8187 : high13 8187 = true
```

### A343099H3.high_8283

```lean
private theorem high_8283 : high13 8283 = true
```

### A343099H3.high_8563

```lean
private theorem high_8563 : high13 8563 = true
```

### A343099H3.high_8787

```lean
private theorem high_8787 : high13 8787 = true
```

### A343099H3.high_8803

```lean
private theorem high_8803 : high13 8803 = true
```

### A343099H3.high_8947

```lean
private theorem high_8947 : high13 8947 = true
```

### A343099H3.high_9003

```lean
private theorem high_9003 : high13 9003 = true
```

### A343099H3.high_9067

```lean
private theorem high_9067 : high13 9067 = true
```

### A343099H3.high_9123

```lean
private theorem high_9123 : high13 9123 = true
```

### A343099H3.high_9307

```lean
private theorem high_9307 : high13 9307 = true
```

### A343099H3.high_9403

```lean
private theorem high_9403 : high13 9403 = true
```

### A343099H3.high_9507

```lean
private theorem high_9507 : high13 9507 = true
```

### A343099H3.high_9843

```lean
private theorem high_9843 : high13 9843 = true
```

### A343099H3.high_9867

```lean
private theorem high_9867 : high13 9867 = true
```

### A343099H3.high_10123

```lean
private theorem high_10123 : high13 10123 = true
```

### A343099H3.high_10147

```lean
private theorem high_10147 : high13 10147 = true
```

### A343099H3.high_10483

```lean
private theorem high_10483 : high13 10483 = true
```

### A343099H3.high_10627

```lean
private theorem high_10627 : high13 10627 = true
```

### A343099H3.high_10707

```lean
private theorem high_10707 : high13 10707 = true
```

### A343099H3.high_10747

```lean
private theorem high_10747 : high13 10747 = true
```

### A343099H3.high_10803

```lean
private theorem high_10803 : high13 10803 = true
```

### A343099H3.high_10987

```lean
private theorem high_10987 : high13 10987 = true
```

### A343099H3.high_11323

```lean
private theorem high_11323 : high13 11323 = true
```

### A343099H3.high_11467

```lean
private theorem high_11467 : high13 11467 = true
```

### A343099H3.high_11587

```lean
private theorem high_11587 : high13 11587 = true
```

### A343099H3.high_11643

```lean
private theorem high_11643 : high13 11643 = true
```

### A343099H3.high_11803

```lean
private theorem high_11803 : high13 11803 = true
```

### A343099H3.high_11883

```lean
private theorem high_11883 : high13 11883 = true
```

### A343099H3.high_12027

```lean
private theorem high_12027 : high13 12027 = true
```

### A343099H3.high_12147

```lean
private theorem high_12147 : high13 12147 = true
```

### A343099H3.high_12307

```lean
private theorem high_12307 : high13 12307 = true
```

### A343099H3.high_12387

```lean
private theorem high_12387 : high13 12387 = true
```

### A343099H3.high_12643

```lean
private theorem high_12643 : high13 12643 = true
```

### A343099H3.high_12763

```lean
private theorem high_12763 : high13 12763 = true
```

### A343099H3.high_13003

```lean
private theorem high_13003 : high13 13003 = true
```

### A343099H3.high_13227

```lean
private theorem high_13227 : high13 13227 = true
```

### A343099H3.high_13267

```lean
private theorem high_13267 : high13 13267 = true
```

### A343099H3.high_13827

```lean
private theorem high_13827 : high13 13827 = true
```

### A343099H3.high_13843

```lean
private theorem high_13843 : high13 13843 = true
```

### A343099H3.high_14107

```lean
private theorem high_14107 : high13 14107 = true
```

### A343099H3.high_14323

```lean
private theorem high_14323 : high13 14323 = true
```

### A343099H3.high_14347

```lean
private theorem high_14347 : high13 14347 = true
```

### A343099H3.high_14403

```lean
private theorem high_14403 : high13 14403 = true
```

### A343099H3.high_14443

```lean
private theorem high_14443 : high13 14443 = true
```

### A343099H3.high_14547

```lean
private theorem high_14547 : high13 14547 = true
```

### A343099H3.high_14667

```lean
private theorem high_14667 : high13 14667 = true
```

### A343099H3.high_14683

```lean
private theorem high_14683 : high13 14683 = true
```

### A343099H3.high_14883

```lean
private theorem high_14883 : high13 14883 = true
```

### A343099H3.high_14947

```lean
private theorem high_14947 : high13 14947 = true
```

### A343099H3.high_15163

```lean
private theorem high_15163 : high13 15163 = true
```

### A343099H3.high_15283

```lean
private theorem high_15283 : high13 15283 = true
```

### A343099H3.high_15387

```lean
private theorem high_15387 : high13 15387 = true
```

### A343099H3.high_15667

```lean
private theorem high_15667 : high13 15667 = true
```

### A343099H3.high_15843

```lean
private theorem high_15843 : high13 15843 = true
```

### A343099H3.high_16003

```lean
private theorem high_16003 : high13 16003 = true
```

### A343099H3.high_16027

```lean
private theorem high_16027 : high13 16027 = true
```

### A343099H3.high_16347

```lean
private theorem high_16347 : high13 16347 = true
```

### A343099H3.high_16867

```lean
private theorem high_16867 : high13 16867 = true
```

### A343099H3.high_16923

```lean
private theorem high_16923 : high13 16923 = true
```

### A343099H3.high_16963

```lean
private theorem high_16963 : high13 16963 = true
```

### A343099H3.high_17187

```lean
private theorem high_17187 : high13 17187 = true
```

### A343099H3.high_17347

```lean
private theorem high_17347 : high13 17347 = true
```

### A343099H3.high_17403

```lean
private theorem high_17403 : high13 17403 = true
```

### A343099H3.high_17427

```lean
private theorem high_17427 : high13 17427 = true
```

### A343099H3.high_17763

```lean
private theorem high_17763 : high13 17763 = true
```

### A343099H3.high_17803

```lean
private theorem high_17803 : high13 17803 = true
```

### A343099H3.high_18043

```lean
private theorem high_18043 : high13 18043 = true
```

### A343099H3.high_18187

```lean
private theorem high_18187 : high13 18187 = true
```

### A343099H3.high_18307

```lean
private theorem high_18307 : high13 18307 = true
```

### A343099H3.high_18363

```lean
private theorem high_18363 : high13 18363 = true
```

### A343099H3.high_18547

```lean
private theorem high_18547 : high13 18547 = true
```

### A343099H3.high_18643

```lean
private theorem high_18643 : high13 18643 = true
```

### A343099H3.high_19083

```lean
private theorem high_19083 : high13 19083 = true
```

### A343099H3.high_19363

```lean
private theorem high_19363 : high13 19363 = true
```

### A343099H3.high_19387

```lean
private theorem high_19387 : high13 19387 = true
```

### A343099H3.high_19723

```lean
private theorem high_19723 : high13 19723 = true
```

### A343099H3.high_19867

```lean
private theorem high_19867 : high13 19867 = true
```

### A343099H3.high_19947

```lean
private theorem high_19947 : high13 19947 = true
```

### A343099H3.high_19987

```lean
private theorem high_19987 : high13 19987 = true
```

### A343099H3.high_20227

```lean
private theorem high_20227 : high13 20227 = true
```

### A343099H3.high_20427

```lean
private theorem high_20427 : high13 20427 = true
```

### A343099H3.high_20563

```lean
private theorem high_20563 : high13 20563 = true
```

### A343099H3.high_20707

```lean
private theorem high_20707 : high13 20707 = true
```

### A343099H3.high_20827

```lean
private theorem high_20827 : high13 20827 = true
```

### A343099H3.high_20883

```lean
private theorem high_20883 : high13 20883 = true
```

### A343099H3.high_21043

```lean
private theorem high_21043 : high13 21043 = true
```

### A343099H3.high_21387

```lean
private theorem high_21387 : high13 21387 = true
```

### A343099H3.high_21547

```lean
private theorem high_21547 : high13 21547 = true
```

### A343099H3.high_21723

```lean
private theorem high_21723 : high13 21723 = true
```

### A343099H3.high_21883

```lean
private theorem high_21883 : high13 21883 = true
```

### A343099H3.high_22003

```lean
private theorem high_22003 : high13 22003 = true
```

### A343099H3.high_22243

```lean
private theorem high_22243 : high13 22243 = true
```

### A343099H3.high_22443

```lean
private theorem high_22443 : high13 22443 = true
```

### A343099H3.high_22467

```lean
private theorem high_22467 : high13 22467 = true
```

### A343099H3.high_22507

```lean
private theorem high_22507 : high13 22507 = true
```

### A343099H3.high_22803

```lean
private theorem high_22803 : high13 22803 = true
```

### A343099H3.high_22947

```lean
private theorem high_22947 : high13 22947 = true
```

### A343099H3.high_23083

```lean
private theorem high_23083 : high13 23083 = true
```

### A343099H3.high_23307

```lean
private theorem high_23307 : high13 23307 = true
```

### A343099H3.high_23347

```lean
private theorem high_23347 : high13 23347 = true
```

### A343099H3.high_23563

```lean
private theorem high_23563 : high13 23563 = true
```

### A343099H3.high_23587

```lean
private theorem high_23587 : high13 23587 = true
```

### A343099H3.high_23683

```lean
private theorem high_23683 : high13 23683 = true
```

### A343099H3.high_23907

```lean
private theorem high_23907 : high13 23907 = true
```

### A343099H3.high_23923

```lean
private theorem high_23923 : high13 23923 = true
```

### A343099H3.high_24123

```lean
private theorem high_24123 : high13 24123 = true
```

### A343099H3.high_24187

```lean
private theorem high_24187 : high13 24187 = true
```

### A343099H3.high_24403

```lean
private theorem high_24403 : high13 24403 = true
```

### A343099H3.high_24523

```lean
private theorem high_24523 : high13 24523 = true
```

### A343099H3.high_24627

```lean
private theorem high_24627 : high13 24627 = true
```

### A343099H3.high_24907

```lean
private theorem high_24907 : high13 24907 = true
```

### A343099H3.high_24963

```lean
private theorem high_24963 : high13 24963 = true
```

### A343099H3.high_25243

```lean
private theorem high_25243 : high13 25243 = true
```

### A343099H3.high_25267

```lean
private theorem high_25267 : high13 25267 = true
```

### A343099H3.high_25323

```lean
private theorem high_25323 : high13 25323 = true
```

### A343099H3.high_26107

```lean
private theorem high_26107 : high13 26107 = true
```

### A343099H3.high_26203

```lean
private theorem high_26203 : high13 26203 = true
```

### A343099H3.high_26427

```lean
private theorem high_26427 : high13 26427 = true
```

### A343099H3.high_26587

```lean
private theorem high_26587 : high13 26587 = true
```

### A343099H3.high_26643

```lean
private theorem high_26643 : high13 26643 = true
```

### A343099H3.high_26763

```lean
private theorem high_26763 : high13 26763 = true
```

### A343099H3.high_27003

```lean
private theorem high_27003 : high13 27003 = true
```

### A343099H3.high_27043

```lean
private theorem high_27043 : high13 27043 = true
```

### A343099H3.high_27267

```lean
private theorem high_27267 : high13 27267 = true
```

### A343099H3.high_27283

```lean
private theorem high_27283 : high13 27283 = true
```

### A343099H3.high_27427

```lean
private theorem high_27427 : high13 27427 = true
```

### A343099H3.high_27483

```lean
private theorem high_27483 : high13 27483 = true
```

### A343099H3.high_27547

```lean
private theorem high_27547 : high13 27547 = true
```

### A343099H3.high_all

```lean
private theorem high_all : seeds.all high13 = true
```

### A343099H3.high_impossible

```lean
private theorem high_impossible (d : ℕ) (hd8 : d % 8 = 3) (hd9 : ¬ 9 ∣ d)
    (hlo : 27557 ≤ d) (hhi : d < 100000000) (hs : Support d)
    (hn : NoSmallSplit d) : False
```

### A343099H3.h3_stronger

```lean
theorem h3_stronger (d : ℕ) (hd9 : ¬ 9 ∣ d) (hd8 : d % 8 = 3)
    (hhi : d < 100000000) (hs : Support d) (hn : NoSmallSplit d) :
    d ∈ cores
```

### A343099H3.h3

```lean
theorem h3 : H3
```

### A343099H3.h3_exact

```lean
theorem h3_exact :
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ)
```

## sources/A343099_H3_next_handover/RealAbelSign.lean

SHA-256 `8b23111e54031b3b7d78892144cb5d39e60db43f2e1896aaf9edfaeeb56f4e82`; 22 declarations; 6 theorem/lemma declarations.

### A343099RealAbel.chi

```lean
def chi (d n : ℕ) : ℤ
```

### A343099RealAbel.coeff

```lean
def coeff (d n : ℕ) : ℤ
```

### A343099RealAbel.partialChi

```lean
def partialChi (d N : ℕ) : ℤ
```

### A343099RealAbel.partialCoeff

```lean
def partialCoeff (d N : ℕ) : ℤ
```

### A343099RealAbel.Lreal

```lean
noncomputable def Lreal (d : ℕ) (s : ℝ) : ℝ
```

### A343099RealAbel.etaCoeff

```lean
def etaCoeff (n : ℕ) : ℤ
```

### A343099RealAbel.etaPartial

```lean
def etaPartial (N : ℕ) : ℤ
```

### A343099RealAbel.etaPartial_eq

```lean
theorem etaPartial_eq (N : ℕ) : etaPartial N = if N % 2 = 1 then 1 else 0
```

### A343099RealAbel.etaReal

```lean
noncomputable def etaReal (s : ℝ) : ℝ
```

### A343099RealAbel.etaReal_nonneg

```lean
theorem etaReal_nonneg (s : ℝ) (hs : 0 ≤ s) : 0 ≤ etaReal s
```

### A343099RealAbel.regularizedProduct

```lean
noncomputable def regularizedProduct (d : ℕ) (s : ℝ) : ℝ
```

### A343099RealAbel.factor_negative

```lean
theorem factor_negative (s : ℝ) (hs : s < 1) :
    1 - Real.rpow 2 (1-s) < 0
```

### A343099RealAbel.regularized_nonpos

```lean
theorem regularized_nonpos (d : ℕ) (s : ℝ) (hs0 : 0 ≤ s) (hs1 : s < 1)
    (hL : 0 ≤ Lreal d s) : regularizedProduct d s ≤ 0
```

### A343099RealAbel.altCoeff

```lean
def altCoeff (d n : ℕ) : ℤ
```

### A343099RealAbel.partialAlt

```lean
def partialAlt (d N : ℕ) : ℤ
```

### A343099RealAbel.ConvolutionPartial

```lean
def ConvolutionPartial : Prop :=
  ∀ d N : ℕ, partialAlt d N = partialCoeff d N - 2*partialCoeff d (N/2)
```

### A343099RealAbel.err

```lean
noncomputable def err (d : ℕ) (ell x : ℝ) : ℝ
```

### A343099RealAbel.linear_cancel

```lean
theorem linear_cancel (d : ℕ) (ell x : ℝ) :
    (partialCoeff d ⌊x⌋₊ : ℝ) - 2*(partialCoeff d ⌊x/2⌋₊ : ℝ) =
      err d ell x - 2*err d ell (x/2)
```

### A343099RealAbel.OrderedProduct

```lean
def OrderedProduct : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
      (altCoeff d n : ℝ) * Real.rpow (n : ℝ) (-(31/32 : ℝ))) atTop
      (𝓝 (etaReal (31/32) * Lreal d (31/32)))
```

### A343099RealAbel.RealAbelIdentity

```lean
def RealAbelIdentity : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    regularizedProduct d (31/32) =
      -(31 : ℝ) * Lreal d 1 + (31/32 : ℝ) *
        ∫ t in Set.Ioi (1 : ℝ), err d (Lreal d 1) t * Real.rpow t (-(31/32 : ℝ)-1)
```

### A343099RealAbel.RealAbelLower

```lean
def RealAbelLower : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
          31*Lreal d 1*u^3 ≤ regularizedProduct d (31/32)
```

### A343099RealAbel.comparison_nonpos

```lean
theorem comparison_nonpos (d : ℕ) (u : ℝ) (hsf : Squarefree d)
    (hmod : d % 8 = 3) (hd : 100000000 ≤ d) (hu : 0 < u)
    (hud : u^64 = (d : ℝ)) (habel : RealAbelLower)
    (hL : 0 ≤ Lreal d (31/32)) :
    1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 - 31*Lreal d 1*u^3 ≤ 0
```

## sources/A343099_structural_next_handover/FiniteDensity.lean

SHA-256 `25b8def7d1bea665a2dbc8a4d1dee7429f8f8576be30b9f138096bf8abb1a3cc`; 11 declarations; 9 theorem/lemma declarations.

### A343099FiniteDensity.card_int_interval

```lean
theorem card_int_interval (s:Finset ℤ) (L U:ℝ) (hLU:L≤U)
    (h:∀ z∈s,L≤(z:ℝ) ∧ (z:ℝ)≤U) : (s.card:ℝ)≤U-L+1
```

### A343099FiniteDensity.strip_count

```lean
theorem strip_count (s:Finset (ℤ×ℤ)) (L U R:ℝ) (centre:ℤ→ℝ)
    (hLU:L≤U) (hR:0≤R)
    (h:∀ v∈s,L≤(v.2:ℝ) ∧ (v.2:ℝ)≤U ∧ |(v.1:ℝ)-centre v.2|≤R) :
    (s.card:ℝ)≤(U-L+1)*(2*R+1)
```

### A343099FiniteDensity.width

```lean
def width (j:Fin 4) : ℝ
```

### A343099FiniteDensity.width_nonneg

```lean
theorem width_nonneg (j:Fin 4):0≤width j
```

### A343099FiniteDensity.width_sq

```lean
theorem width_sq (j:Fin 4) (u v:ℝ) (hv:0≤v)
    (hj:(j.val:ℝ)/4≤v) (hell:u^2+v^2≤1) : |u|≤width j
```

### A343099FiniteDensity.piece

```lean
private noncomputable def piece (s:Finset (ℤ×ℤ)) (Y:ℝ) (j:Fin 4) (neg:Bool) : Finset (ℤ×ℤ)
```

### A343099FiniteDensity.ellipse_count

```lean
theorem ellipse_count (s:Finset (ℤ×ℤ)) (X Y:ℝ) (centre:ℤ→ℝ)
    (hX:0<X) (hY:0<Y)
    (hell:∀ v∈s, (((v.1:ℝ)-centre v.2)/X)^2+((v.2:ℝ)/Y)^2≤1) :
    (s.card:ℝ)≤(Y/2+2)*(2*X*(85/24)+4)
```

### A343099FiniteDensity.finite_density_bound

```lean
theorem finite_density_bound (D H A ell r:ℝ) (hd:100000000≤D) (hh:1≤H)
    (hr:0<r) (hrs:r^2=D)
    (hcount:2*A≤H*((85/12)*D^4/r+19*D^2+8))
    (herr:D^4*ell≤A+2*D^2*r+D/2) : ell*r≤(18/5)*H
```

### A343099FiniteDensity.power_bound_128

```lean
theorem power_bound_128 (d h:ℕ) (u ell F:ℝ) (hd:100000000≤d)
    (hu:0<u) (hud:u^64=(d:ℝ))
    (hclass:ell*u^32≤(18/5)*(h:ℝ))
    (hcomparison:1-1/u^93-(9/4:ℝ)*(31/15)/u^13-31*ell*u^3≤F)
    (hF:F≤0) : d^29<(128*h)^64
```

### A343099FiniteDensity.power_gap_128

```lean
theorem power_gap_128 (d h m:ℕ) (hd:100000000*8^m≤d) (hh:h≤32*2^m) : (128*h)^64<d^29
```

### A343099FiniteDensity.form_count

```lean
theorem form_count (s:Finset (ℤ×ℤ)) (a b c D T:ℝ)
    (ha:1≤a) (haD:a≤D) (hT:0<T) (hD:4*a*c-b^2=D)
    (hs:∀ v∈s,a*(v.1:ℝ)^2+b*(v.1:ℝ)*(v.2:ℝ)+c*(v.2:ℝ)^2≤T) :
    (s.card:ℝ)≤(85/12)*T/Real.sqrt D+19*Real.sqrt T+8
```

## sources/A343099_structural_next_handover/FormReduction.lean

SHA-256 `228a7e25cfb5f5fb72b2ab552645c2b9feefb8a984b98927e3191ed118b12944`; 23 declarations; 15 theorem/lemma declarations.

### A343099FormReduction.Form

```lean
abbrev Form
```

### A343099FormReduction.Q

```lean
def Q (a b c x y : ℤ) : ℤ
```

### A343099FormReduction.polar

```lean
def polar (a b c x y z w : ℤ) : ℤ
```

### A343099FormReduction.D

```lean
def D (a b c : ℤ) : ℤ
```

### A343099FormReduction.Canonical

```lean
def Canonical (a b c : ℤ) : Prop :=
  0<a ∧ -a<b ∧ b≤a ∧ a≤c ∧ (a=c→0≤b)
```

### A343099FormReduction.reducedForms

```lean
def reducedForms (d : ℕ) : Finset Form
```

### A343099FormReduction.Pullback

```lean
def Pullback (a b c A B C : ℤ) : Prop :=
  ∃ x y z w : ℤ, x*w-y*z=1 ∧
    ∀ u v : ℤ, Q a b c u v=Q A B C (x*u+z*v) (y*u+w*v)
```

### A343099FormReduction.pullback_trans

```lean
theorem pullback_trans {a b c A B C α β γ : ℤ}
    (h1:Pullback a b c A B C) (h2:Pullback A B C α β γ) : Pullback a b c α β γ
```

### A343099FormReduction.shear

```lean
theorem shear (a b c t:ℤ) : Pullback a b c a (b+2*a*t) (a*t^2+b*t+c)
```

### A343099FormReduction.swap

```lean
theorem swap (a b c:ℤ) : Pullback a b c c (-b) a
```

### A343099FormReduction.centered

```lean
theorem centered (a b:ℤ) (ha:0<a) :
    -a < b+2*a*((a-b)/(2*a)) ∧ b+2*a*((a-b)/(2*a)) ≤ a
```

### A343099FormReduction.reduce_aux

```lean
private theorem reduce_aux (N:ℕ) :
    ∀ a b c:ℤ, a.toNat=N → 0<a → 0<D a b c →
      ∃ A B C:ℤ, Canonical A B C ∧ D A B C=D a b c ∧ Pullback a b c A B C
```

### A343099FormReduction.reduce_form

```lean
theorem reduce_form (a b c:ℤ) (ha:0<a) (hd:0<D a b c) :
    ∃ A B C:ℤ, Canonical A B C ∧ D A B C=D a b c ∧ Pullback a b c A B C
```

### A343099FormReduction.canonical_bounds

```lean
theorem canonical_bounds {a b c d:ℤ} (hcan:Canonical a b c) (hD:D a b c=d) :
    1≤a ∧ a≤d ∧ -d≤b ∧ b≤d ∧ 1≤c ∧ c≤d
```

### A343099FormReduction.primitive_of_squarefree

```lean
theorem primitive_of_squarefree {d:ℕ} (hsf:Squarefree d) {a b c:ℤ}
    (hD:D a b c=(d:ℤ)) : Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs)=1
```

### A343099FormReduction.canonical_mem

```lean
theorem canonical_mem {d:ℕ} (hsf:Squarefree d) {a b c:ℤ}
    (hcan:Canonical a b c) (hD:D a b c=(d:ℤ)) : (a,b,c)∈reducedForms d
```

### A343099FormReduction.root_form_lift

```lean
theorem root_form_lift (d:ℕ) (hd:0<d) (hsf:Squarefree d) (m b c:ℤ)
    (hm:0<m) (hD:D m b c=(d:ℤ)) :
    ∃ A B C x y z w:ℤ, (A,B,C)∈reducedForms d ∧ x*w-y*z=1 ∧
      Q A B C x y=m ∧ polar A B C x y z w=b ∧ Q A B C z w=c
```

### A343099FormReduction.completion_shift

```lean
theorem completion_shift {a b c x y z w z' w':ℤ}
    (hdet:x*w-y*z=1) (hdet':x*w'-y*z'=1) :
    ∃ k:ℤ, z'=z+k*x ∧ w'=w+k*y ∧
      polar a b c x y z' w' = polar a b c x y z w+2*Q a b c x y*k
```

### A343099FormReduction.root_unique

```lean
theorem root_unique {m r s k:ℤ} (hm:0<m) (hr:0≤r) (hr':r<m)
    (hs:0≤s) (hs':s<m) (he:2*s+1=2*r+1+2*m*k) : s=r
```

### A343099FormReduction.repeated_collision

```lean
theorem repeated_collision {n a b c e:ℤ} (hn:0<n)
    (ha:0<a) (hb:0<b) (hc:0<c) (he:0<e)
    (h1:2*a^2+b^2=n) (h2:2*c^2+e^2=n)
    (hmod:n∣b*c-a*e ∨ n∣b*c+a*e) : b*c=a*e
```

### A343099FormReduction.boundary

```lean
def boundary (u v:ℤ) : Form
```

### A343099FormReduction.boundary_properties

```lean
theorem boundary_properties {d:ℕ} (hsf:Squarefree d) {u v:ℤ}
    (hu:0<u) (huv:u<v) (hprod:u*v=(d:ℤ))
    (h4:4*((u+v)/4)=u+v) (h2:2*((v-u)/2)=v-u) :
    let f
```

### A343099FormReduction.interior_form

```lean
theorem interior_form {d:ℕ} (hsf:Squarefree d) {q b c:ℤ}
    (hq:0<q) (hb0:-q<b) (hb1:b<q)
    (hdisc:4*q*c-b^2=(d:ℤ)) (hlarge:4*q^2<(d:ℤ)) :
    (q,b,c)∈reducedForms d ∧ b<q ∧ q<c
```

## sources/A343099_structural_next_handover/PrimeLift.lean

SHA-256 `b1d87424ddfb95adbec04afa6ba4da194fcb97edf0b754cdeb61601f1cb782f8`; 62 declarations; 42 theorem/lemma declarations.

### A343099Lift.Rep

```lean
def Rep (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2*a+1)^2 + (2*b+1)^2 + (2*c+1)^2
```

### A343099Lift.SqRep

```lean
def SqRep (n : ℕ) : Prop :=
  ∃ x y z : ℤ, x^2+y^2+z^2 = (n : ℤ) ∧
    x^2 ≠ y^2 ∧ x^2 ≠ z^2 ∧ y^2 ≠ z^2
```

### A343099Lift.cores

```lean
def cores : Finset ℕ
```

### A343099Lift.exceptions

```lean
def exceptions : Finset ℕ
```

### A343099Lift.residue_check

```lean
private theorem residue_check : ∀ r : Fin 8,
    (r.val^2 % 8 = 0 ∨ r.val^2 % 8 = 1 ∨ r.val^2 % 8 = 4) ∧
      (r.val^2 % 8 = 1 → r.val % 2 = 1) ∧
      (r.val % 2 = 1 → r.val^2 % 8 = 1)
```

### A343099Lift.sqRes

```lean
private theorem sqRes (n : ℕ) :
    (n^2 % 8 = 0 ∨ n^2 % 8 = 1 ∨ n^2 % 8 = 4) ∧
      (n^2 % 8 = 1 → n % 2 = 1) ∧
      (n % 2 = 1 → n^2 % 8 = 1)
```

### A343099Lift.three_odd

```lean
private theorem three_odd {a b c n : ℕ} (h : a^2+b^2+c^2=n) (hn : n%8=3) :
    a%2=1 ∧ b%2=1 ∧ c%2=1
```

### A343099Lift.mk_sorted

```lean
private theorem mk_sorted (n a b c : ℕ) (hab : a<b) (hbc : b<c)
    (ha : a%2=1) (hb : b%2=1) (hc : c%2=1) (hn : n=a^2+b^2+c^2) : Rep n
```

### A343099Lift.abs_sq

```lean
private theorem abs_sq (x : ℤ) : (x.natAbs : ℤ)^2=x^2
```

### A343099Lift.rep_of_sqRep

```lean
theorem rep_of_sqRep {n : ℕ} (hn : n%8=3) (h : SqRep n) : Rep n
```

### A343099Lift.scale_rep

```lean
theorem scale_rep {n f : ℕ} (ho : f%2=1) (hr : Rep n) : Rep (n*f^2)
```

### A343099Lift.mod_scale

```lean
private theorem mod_scale (d p : ℕ) (hd : d%8=3) (hp : p%2=1) : (d*p^2)%8=3
```

### A343099Lift.prime_not_sq

```lean
private theorem prime_not_sq {p m : ℕ} (hp : Nat.Prime p) : m^2 ≠ p
```

### A343099Lift.prime_not_square_div

```lean
private theorem prime_not_square_div {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q) :
    ¬ q*q ∣ p
```

### A343099Lift.cast_two_ne_zero

```lean
private theorem cast_two_ne_zero {p : ℕ} (hp : Nat.Prime p) (hp2 : 2<p) :
    (2 : ZMod p) ≠ 0
```

### A343099Lift.norm2_positive

```lean
private theorem norm2_positive {p : ℕ} (hp : Nat.Prime p) (hp2 : 2<p)
    (u v : ℤ) (h : u^2+2*v^2=(p:ℤ)) :
    ∃ x y : ℤ, 0<x ∧ 0<y ∧ x^2+2*y^2=(p:ℤ)
```

### A343099Lift.exists_norm2

```lean
theorem exists_norm2 {p : ℕ} (hp : Nat.Prime p) (hp2 : 2<p)
    [Fact (Nat.Prime p)] (r : ZMod p) (hr : r^2+2=0) :
    ∃ x y : ℤ, 0<x ∧ 0<y ∧ x^2+2*y^2=(p:ℤ)
```

### A343099Lift.U

```lean
variable {R : Type*} [CommRing R]
def U (a b x y : R) : R
```

### A343099Lift.V

```lean
variable {R : Type*} [CommRing R]
def V (a b x y : R) : R
```

### A343099Lift.W

```lean
variable {R : Type*} [CommRing R]
def W (_a b x y : R) : R
```

### A343099Lift.norm2_identity

```lean
variable {R : Type*} [CommRing R]
theorem norm2_identity (a b x y : R) :
    U a b x y ^ 2 + V a b x y ^ 2 + W a b x y ^ 2 =
      (2*a^2+b^2)*(x^2+2*y^2)^2
```

### A343099Lift.norm2_difference

```lean
variable {R : Type*} [CommRing R]
theorem norm2_difference (a b x y : R) :
    U a b x y ^ 2 - V a b x y ^ 2 = 8*(x^2+2*y^2)*a*x*y*b
```

### A343099Lift.ModCert

```lean
def ModCert (q : ℕ) (a b : ℤ) : Prop :=
  ∀ x y : ZMod q,
    U (a:ZMod q) (b:ZMod q) x y ^2 = W (a:ZMod q) (b:ZMod q) x y ^2 ∨
    V (a:ZMod q) (b:ZMod q) x y ^2 = W (a:ZMod q) (b:ZMod q) x y ^2 → x=0 ∧ y=0
```

### A343099Lift.modCert19

```lean
private theorem modCert19 : ModCert 7 3 1
```

### A343099Lift.modCert43

```lean
private theorem modCert43 : ModCert 5 3 5
```

### A343099Lift.modCert51

```lean
private theorem modCert51 : ModCert 5 5 1
```

### A343099Lift.modCert67

```lean
private theorem modCert67 : ModCert 7 3 7
```

### A343099Lift.modCert123

```lean
private theorem modCert123 : ModCert 5 7 5
```

### A343099Lift.modCert163

```lean
private theorem modCert163 : ModCert 11 9 1
```

### A343099Lift.modCert187

```lean
private theorem modCert187 : ModCert 5 9 5
```

### A343099Lift.modCert267

```lean
private theorem modCert267 : ModCert 5 11 5
```

### A343099Lift.modCert627

```lean
private theorem modCert627 : ModCert 7 17 7
```

### A343099Lift.mod_collision

```lean
private theorem mod_collision {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    {a b x y : ℤ} (hc : ModCert q a b) (hN : x^2+2*y^2=(p:ℤ)) :
    U a b x y ^2 ≠ W a b x y ^2 ∧ V a b x y ^2 ≠ W a b x y ^2
```

### A343099Lift.square_eq_sign

```lean
private theorem square_eq_sign {x y : ℤ} (h : x^2=y^2) : x=y ∨ x= -y
```

### A343099Lift.special3

```lean
private theorem special3 {p : ℕ} (hp : Nat.Prime p) (hp2 : 2<p) (hp3 : p≠3)
    (x y : ℤ) (hx : 0<x) (hy : 0<y) (hN : x^2+2*y^2=(p:ℤ)) :
    U 1 1 x y ^2≠W 1 1 x y ^2 ∧ V 1 1 x y ^2≠W 1 1 x y ^2
```

### A343099Lift.modCert11

```lean
private theorem modCert11 : ∀ x y : ZMod 3,
    U 1 3 x y ^2 = W 1 3 x y ^2 ∨ V 1 3 x y ^2=W 1 3 x y ^2 → x^2+2*y^2=0
```

### A343099Lift.special11

```lean
private theorem special11 {p : ℕ} (hp : Nat.Prime p) (hp3 : p≠3)
    (x y : ℤ) (hN : x^2+2*y^2=(p:ℤ)) :
    U 1 3 x y ^2≠W 1 3 x y ^2 ∧ V 1 3 x y ^2≠W 1 3 x y ^2
```

### A343099Lift.diag1

```lean
variable {R : Type*} [CommRing R]
def diag1 (w x y z : R) : R
```

### A343099Lift.diag2

```lean
variable {R : Type*} [CommRing R]
def diag2 (w x y z : R) : R
```

### A343099Lift.diag3

```lean
variable {R : Type*} [CommRing R]
def diag3 (w x y z : R) : R
```

### A343099Lift.rot1

```lean
variable {R : Type*} [CommRing R]
def rot1 (w x y z a b c : R) : R
```

### A343099Lift.rot2

```lean
variable {R : Type*} [CommRing R]
def rot2 (w x y z a b c : R) : R
```

### A343099Lift.rot3

```lean
variable {R : Type*} [CommRing R]
def rot3 (w x y z a b c : R) : R
```

### A343099Lift.rotation_norm

```lean
variable {R : Type*} [CommRing R]
theorem rotation_norm (w x y z a b c : R) :
    rot1 w x y z a b c ^2 + rot2 w x y z a b c ^2 + rot3 w x y z a b c ^2 =
      (w^2+x^2+y^2+z^2)^2*(a^2+b^2+c^2)
```

### A343099Lift.pair_zero

```lean
private theorem pair_zero {K : Type*} [Field K]
    (hroot : ¬∃ r:K, r^2+2=0) {a b c:K}
    (hN:a^2+b^2+c^2=0) (he:a^2=b^2) : a=0 ∧ b=0 ∧ c=0
```

### A343099Lift.isotropic_collision_zero

```lean
private theorem isotropic_collision_zero {K : Type*} [Field K]
    (hroot : ¬∃ r:K, r^2+2=0) {a b c:K}
    (hN:a^2+b^2+c^2=0) (he:a^2=b^2 ∨ a^2=c^2 ∨ b^2=c^2) : a=0 ∧ b=0 ∧ c=0
```

### A343099Lift.sign_coeff_zero

```lean
private theorem sign_coeff_zero {K : Type*} [Field K] (h2:(2:K)≠0)
    {A B C a b:K} (hab:a≠0 ∨ b≠0)
    (h1:A*a+B*a+C*b=0) (h2a:A*(-a)+B*a+C*b=0)
    (h3:A*b+B*a+C*a=0) (h4:A*(-b)+B*a+C*a=0) : A=0
```

### A343099Lift.four_zero

```lean
private theorem four_zero {K : Type*} [Field K] (h2:(2:K)≠0)
    {w x y z:K} (hn:w^2+x^2+y^2+z^2=0)
    (h1:diag1 w x y z=0) (h2':diag2 w x y z=0) (h3:diag3 w x y z=0) :
      w=0 ∧ x=0 ∧ y=0 ∧ z=0
```

### A343099Lift.nonresidue_lift

```lean
theorem nonresidue_lift {p d:ℕ} (hp:Nat.Prime p) (hp2:2<p) [Fact (Nat.Prime p)]
    (hroot:¬∃ r:ZMod p,r^2+2=0) (a b:ℤ) (hbase:2*a^2+b^2=(d:ℤ))
    (hcop:∃ s t:ℤ,s*a+t*b=1) : SqRep (d*p^2)
```

### A343099Lift.prime_lift_pair

```lean
private theorem prime_lift_pair {p d:ℕ} (hp:Nat.Prime p) (hp2:2<p)
    (a b:ℤ) (ha:0<a) (hb:0<b) (hbase:2*a^2+b^2=(d:ℤ))
    (hcop:∃ s t:ℤ,s*a+t*b=1)
    (hc:∀ x y:ℤ,0<x→0<y→x^2+2*y^2=(p:ℤ)→
      U a b x y ^2≠W a b x y ^2 ∧ V a b x y ^2≠W a b x y ^2) : SqRep (d*p^2)
```

### A343099Lift.prime_lift

```lean
theorem prime_lift (d p:ℕ) (hd:d∈cores) (hp:Nat.Prime p) (hp2:2<p)
    (he:¬(p=3 ∧ (d=3 ∨ d=11))) : Rep (d*p^2)
```

### A343099Lift.descent

```lean
private theorem descent {d f m:ℕ} (hf:f%2=1) (hm:m∣f) (hb:¬Rep (d*f^2)) : ¬Rep (d*m^2)
```

### A343099Lift.direct_multiplier

```lean
theorem direct_multiplier (d f:ℕ) (hd:d∈cores) (hf:0<f) (hodd:f%2=1)
    (hbad:¬Rep (d*f^2)) : d*f^2∈exceptions
```

### A343099Lift.Support

```lean
def Support (d:ℕ) : Prop := ∀ p:ℕ, Nat.Prime p → p∣d → p%8=1 ∨ p%8=3
```

### A343099Lift.NoSmallSplit

```lean
def NoSmallSplit (d:ℕ) : Prop := ∀ q:ℕ, Nat.Prime q → q%2=1 → 4*q^2<d →
  ∀ r:ℕ, 0<r → r<q → (r^2+d)%q≠0
```

### A343099Lift.H1SF

```lean
def H1SF : Prop := ∀ d:ℕ, Squarefree d → d%8=3 → ¬Rep d → Support d ∧ NoSmallSplit d
```

### A343099Lift.H2

```lean
def H2 : Prop := ∀ d:ℕ, Squarefree d → d%8=3 → ¬Rep d → Support d → d<100000000
```

### A343099Lift.H3

```lean
def H3 : Prop := ∀ d:ℕ, Squarefree d → d%8=3 → d<100000000 →
  Support d → NoSmallSplit d → d∈cores
```

### A343099Lift.Target

```lean
def Target : Prop := ∀ n:ℕ, n%8=3 → (Rep n ↔ n∉exceptions)
```

### A343099Lift.finiteNegative

```lean
private theorem finiteNegative : ∀ a b c:Fin 13, a.val<b.val → b.val<c.val →
    (2*a.val+1)^2+(2*b.val+1)^2+(2*c.val+1)^2∉exceptions
```

### A343099Lift.exceptionsNotRepresented

```lean
theorem exceptionsNotRepresented (n:ℕ) (hn:n∈exceptions) : ¬Rep n
```

### A343099Lift.assemble_squarefree

```lean
theorem assemble_squarefree (h1:H1SF) (h2:H2) (h3:H3) : Target
```

## sources/a343099_h2_source_handover/H2Reconstruction.lean

SHA-256 `6c1f43dac21c29a33e06baa57720c0e50d964ed919ad496c860c8a8f08fe1a3e`; 28 declarations; 10 theorem/lemma declarations.

### A343099H2.Rep

```lean
def Rep (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2
```

### A343099H2.Support

```lean
def Support (d : ℕ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3
```

### A343099H2.H2

```lean
def H2 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → Support d →
    d < 100000000
```

### A343099H2.Form

```lean
abbrev Form
```

### A343099H2.reducedForms

```lean
def reducedForms (d : ℕ) : Finset Form
```

### A343099H2.h

```lean
def h (d : ℕ) : ℕ
```

### A343099H2.chi

```lean
def chi (d n : ℕ) : ℤ
```

### A343099H2.coeff

```lean
def coeff (d n : ℕ) : ℤ
```

### A343099H2.partialChi

```lean
def partialChi (d N : ℕ) : ℤ
```

### A343099H2.partialCoeff

```lean
def partialCoeff (d N : ℕ) : ℤ
```

### A343099H2.Lreal

```lean
noncomputable def Lreal (d : ℕ) (s : ℝ) : ℝ
```

### A343099H2.MinimalCount

```lean
def MinimalCount : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → 100000000 ≤ d →
    h d = 2^(d.primeFactors.card - 1)
```

### A343099H2.SupportGrowth

```lean
def SupportGrowth : Prop :=
  ∀ d : ℕ, Squarefree d → Support d → 100000000 ≤ d →
    100000000 * 8^(d.primeFactors.card - 6) ≤ d
```

### A343099H2.FormDensity

```lean
def FormDensity : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      Lreal d 1 * u^32 = Real.pi * (h d : ℝ)
```

### A343099H2.AbelLower

```lean
def AbelLower : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
          31 * Lreal d 1 * u^3 ≤
        (riemannZeta ((31/32 : ℝ) : ℂ)).re * Lreal d (31/32)
```

### A343099H2.root_exists

```lean
private theorem root_exists (d : ℕ) (hd : 100000000 ≤ d) :
    ∃ u : ℝ, 0 < u ∧ u^64 = (d : ℝ)
```

### A343099H2.hyperbola_error_core

```lean
theorem hyperbola_error_core (d u v R T B I E : ℝ)
    (hprod : d*v = u)
    (hR : |R| ≤ u) (hT : |T| ≤ (d/2)*v)
    (hB : |B| ≤ d/2) (hI : |I| ≤ (d/2)*v)
    (hE : E = R+T+B-I) : |E| ≤ 2*u+d/2
```

### A343099H2.CandidateSign

```lean
def CandidateSign : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → 100000000 ≤ d →
    0 ≤ Lreal d (31/32)
```

### A343099H2.ZetaSign

```lean
def ZetaSign : Prop := (riemannZeta ((31/32 : ℝ) : ℂ)).re ≤ 0
```

### A343099H2.root_bounds

```lean
private theorem root_bounds (d : ℕ) (hd : 100000000 ≤ d)
    (u : ℝ) (hu : 0 < u) (hud : u^64 = (d : ℝ)) :
    40 < u^13 ∧ 1000 < u^93
```

### A343099H2.power_bound_of_sign

```lean
theorem power_bound_of_sign (d hcount : ℕ) (u ell F : ℝ)
    (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (hclass : ell * u^32 = Real.pi * (hcount : ℝ))
    (hcomparison : 1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
      31*ell*u^3 ≤ F) (hF : F ≤ 0) :
    d^29 < (112*hcount)^64
```

### A343099H2.power_gap

```lean
theorem power_gap (d hcount m : ℕ)
    (hd : 100000000 * 8^m ≤ d) (hh : hcount ≤ 32*2^m) :
    (112*hcount)^64 < d^29
```

### A343099H2.count_le

```lean
theorem count_le (k : ℕ) : 2^(k-1) ≤ 32*2^(k-6)
```

### A343099H2.smallPrimes

```lean
private def smallPrimes : Finset ℕ
```

### A343099H2.small_complete

```lean
private theorem small_complete : ∀ p : Fin 59,
    Nat.Prime p.val → (p.val % 8 = 1 ∨ p.val % 8 = 3) →
      p.val ∈ smallPrimes
```

### A343099H2.support_growth_proof

```lean
private theorem support_growth_proof : SupportGrowth
```

### A343099H2.large_bad_negative

```lean
theorem large_bad_negative (hmin : MinimalCount)
    (hdensity : FormDensity) (habel : AbelLower) (hzeta : ZetaSign)
    (d : ℕ) (hsf : Squarefree d) (hmod : d % 8 = 3)
    (hbad : ¬ Rep d) (hsupp : Support d) (hlarge : 100000000 ≤ d) :
    Lreal d (31/32) < 0
```

### A343099H2.h2_from_leaves

```lean
theorem h2_from_leaves (hmin : MinimalCount)
    (hdensity : FormDensity) (habel : AbelLower)
    (hsign : CandidateSign) (hzeta : ZetaSign) : H2
```
