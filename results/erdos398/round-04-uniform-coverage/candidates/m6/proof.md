# Erdős 398, Round 4 — Route F: coverage budgets and adverse models

## Result and status

This note does **not** prove uniform fixed-`k`/fixed-`r` coverage, does not give the requested new bound on actual consecutive coprimes, and does not solve Brocard's problem. It proves three scoped results:

1. the fixed-`K` existential sign collapses to the low-2-adic side once `n` is explicitly large enough;
2. the full local prime-block and exact 2-adic system has an **odd-height normal form**, with a sharp Archimedean-window threshold and explicit countermodels;
3. even exact product, exact block allocation, coprimality after halving, high complexity on both sides, and relative balance to better than `10^(-6)` do not imply difference two.

It also derives the exact growing-parameter budgets that the two R3 divisor estimates would need. All countermodels below are explicitly models of named **relaxed** implications. None is represented as a counterexample to `n!+1=x^2`.

## Dependencies and frozen population

- **M** (proved here): elementary algebra, valuations, and the displayed constructions.
- **R3**: `results/erdos398/round-03-synthesis/candidates/m1/synthesis.md`, frozen SHA-256 `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`. I use only its Proposition 1 and divisor Lemmas A–B as labelled inputs for Sections 1 and 5. In particular, Lemma A uses its stated Chebyshev upper estimate and Lemma B uses `v_p(n!)<=n/(p-1)`. No new classical theorem is imported here.
- **C**: `exact_controls.py` and `exact-controls.stdout`, standard-library exact integer checks. No floating-point output is a proof ingredient.

Throughout, `n>=4` and `x>1` are integers, `s=v_2(n!)`, and

`K(m)=max_p v_p(m)`,  `omega(m)=#{p:p|m}`.

An actual solution means `(n,x)` with `n!+1=x^2`; its population and each existential sign are unchanged. For odd `x`, `(x-1)(x+1)=n!` gives the full odd-block allocation and

`{v_2(x-1),v_2(x+1)}={1,s-1}`.                         (V2)

## 1. Exact AND/OR coverage map and a sign simplification

For fixed `k>=2` and `r>=1`, define on actual solutions

`P_k : exists eps in {+1,-1}: K(x-eps)<k`,

`Q_r : exists eps in {+1,-1}: omega(x-eps)<=r`.

R3 pays `P_k` by a finite range and pays `Q_r` by a finite range for each fixed `r` (and each fixed integer `a>2` used in its bound). It does **not** pay the complementary populations

`U_k : K(x-1)>=k AND K(x+1)>=k`,

`V_r : omega(x-1)>r AND omega(x+1)>r`.

More generally, if finitely many branch predicates `C_i` respectively imply `n<=B_i`, and if their disjunction covers a population, then that population has `n<=max_i B_i`. Without a proof of that disjunction, the unpaid population is exactly the conjunction `AND_i (not C_i)`. Overlaps cannot substitute for coverage. This is the budget rule used here; no branch cutoff below is promoted to a universal bound.

### Lemma 1 (fixed-K sign collapse; M)

Fix `k>=2`. On actual solutions with `n>=2k+2`, let `lambda` be the sign with `v_2(x-lambda)=1`. Then

`P_k  <==>  K(x-lambda)<k`.

**Proof.** The even integers `2,4,...,2 floor(n/2)` already give `s>=floor(n/2)`. The other side `x+lambda` has valuation `s-1`, hence

`K(x+lambda)>=s-1>=floor(n/2)-1>=k`.

So the high-2-adic side cannot witness `P_k`. If `P_k` holds, its witness must therefore be `lambda`; the converse is immediate. Both sides refer to the same original solution. ∎

This removes only a sign ambiguity. It supplies no bound on `K(x-lambda)`. There is no analogous distinct-prime collapse proved here, so `Q_r` remains a genuine two-sign existential.

The controls confirm that the high side is not needed at `(n,x)=(7,71)` for `k=2`: the low side is `70` with `K=1`, while `72` has `K=3`. At `(5,11)`, `K(10)=1` but `K(12)=2`, also refuting any both-signs upgrade.

## 2. Odd-height normal form of the complete local system

For `n>=4,x>1`, define **Local(n,x)** by:

1. `x` is odd;
2. for every odd prime `p`, the complete block `q_p=p^(v_p(n!))` divides `x^2-1`;
3. `v_2(x^2-1)=s`.

Condition 2 puts every odd block wholly into one of `x-1,x+1`, since their gcd is 2. Condition 3 is exactly (V2), because for odd `x`,

`v_2(x^2-1)=v_2(x-1)+v_2(x+1)`

and one of the two valuations is 1.

### Theorem 2 (odd-height completion; M)

`Local(n,x)` is equivalent to

`x^2-1=h n!  for some positive odd integer h`.               (H)

Under either form, all full odd blocks and (V2) hold. Actual Brocard solutions with `n>=4` are precisely the `h=1` cases.

**Proof.** If Local holds, its odd-block divisibilities and exact power of 2 show `n! | x^2-1`, with the quotient having 2-adic valuation zero. Thus the quotient is a positive odd integer. Conversely, if (H) holds with odd `h`, then `x^2` is odd, `n! | x^2-1`, and

`v_2(x^2-1)=v_2(h)+s=s`.

Every odd full block consequently divides `x^2-1`; oddness of `gcd(x-1,x+1)` prevents it from splitting between the factors. The valuation identity above gives (V2). The last sentence is immediate from the defining equation. ∎

### Corollary 3 (sharp finite-height window; M)

Let `H>=1` be an integer. Local together with `x^2<=H n!` implies

`h` is odd and `h<=H-1`.

In particular:

- for `H<=3`, it forces `h=1`, hence the exact product `x^2=n!+1`;
- for `H=4`, it leaves exactly the two height branches `h=1 OR h=3`, and the second branch is realized.

**Proof.** From `h n!+1<=H n!` follows `(H-h)n!>=1`; integrality gives `h<=H-1`. The odd-height values for `H=3` and `H=4` are respectively `{1}` and `{1,3}`. At `n=5,x=19`,

`19^2-1=360=3*120`,  `19^2=361<=4*120=480`,

so the `h=3` branch is nonempty. ∎

The same `(5,19)` model has

`x-1=18=2*3^2`,  `x+1=20=2^2*5`,

so both cofactors have `(K,omega)=(2,2)`, and `(V2)` is `{1,2}` as required by `s=3`. Also `18∤120` but `20|120`; only the first cofactor escapes the divisor hypothesis, and no claim that both escape it is made. This model therefore refutes the following named bridge for every integer `H>=4`:

**Local-Archimedean product bridge LAP(H).** *If Local(n,x) and `x^2<=H n!`, then necessarily `x^2=n!+1`.*

Corollary 3 proves LAP(H) for `H<=3` and `(5,19)` refutes it for `H>=4`. This is a sharp threshold for this relaxed system, not a result about additional solutions of Brocard's equation.

### Proposition 4 (local data alone has no Archimedean bound; M)

For every `n>=4` and every positive odd `t`, put

`x_t=1+(n!/2)t`,   `h_t=t+(n!/4)t^2`.

Then `h_t` is odd, `x_t^2-1=h_t n!`, and Local(`n,x_t`) holds. In particular, even for fixed `n`, Local does not bound `x`.

**Proof.** Since `n>=4`, `n!/4` is an even integer. Thus `h_t` is odd for odd `t`. Direct expansion gives

`x_t^2-1=n!t+(n!^2/4)t^2=h_t n!`.

Theorem 2 finishes. As `t` runs through odd positive integers, `x_t` is unbounded and `h_t` grows quadratically. ∎

For example, `(n,t)=(4,1)` gives `x=13,h=7` and `13^2-1=7*4!`.

Two guards are necessary in these statements:

- `(n,x)=(6,19)` has `x^2-1=n!/2`, but `v_2(x^2-1)=3` while `s=4`; weakening modulus `n!` to `n!/2` loses (V2).
- `(n,x)=(4,7)` has `x^2-1=2n!`, so full `n!` divisibility alone still permits an even height and fails exact (V2).

These examples exclude composite-modulus or weakened-2-adic upgrades.

## 3. Exact product and near-balance still do not give difference two

Section 2 relaxes the product while preserving the additive consecutive form. This section tests the complementary relaxation: preserve the exact product and block allocation, but relax difference two.

For fixed parameters, name the following proposed inference:

**Complexity-balance bridge CBB(k,r,rho).** *Suppose `AB=n!`, `gcd(A,B)=2`, the full odd blocks and the `2`-adic valuations are allocated as in an actual all-subsets candidate, and `max(A,B)/min(A,B)<rho`. Then at least one of*

`|A-B|=2`,  `min(K(A),K(B))<k`,  `min(omega(A),omega(B))<=r`

*holds.*

### Theorem 5 (a common countermodel for a parameter range; M,C)

At `n=69`, there is such a pair satisfying all the hypotheses with

`rho=1000001/1000000=1.000001`,

but with

`A-B!=2`,  `K(A)=32`, `K(B)=65`,  `omega(A)=12`, `omega(B)=8`.

Consequently CBB(k,r,rho) is false for every

`2<=k<=32`,  `1<=r<=7`,  `rho>=1.000001`.

**Construction and proof.** Here `s=66`. Let `e_p=v_p(69!)` and choose

`J={3,11,13,17,23,29,31,43,47,53,61}`.

Set

`S=product_(p in J) p^(e_p)`,  `T=product_(p odd,p<=69,p notin J) p^(e_p)`,

`A=2S`,  `B=2^65 T`.

Then `AB=69!`, `gcd(A,B)=2`, and the odd-block/2-adic allocation is exact. Explicitly,

```text
A = 13081381587514336039907319635482903267976010403086
B = 13081374569141149309402219527798784000000000000000
A-B = 7018373186730505100107684119267976010403086
```

The complete factorizations and exact product are checked in C. In particular, the largest exponent in `A` is `e_3=32`, that in `B` is `65`, and the numbers of primes are respectively `1+|J|=12` and `1+(18-|J|)=8`. Also `A>B`, and exact integer cross-multiplication gives

`1000000 A < 1000001 B`,

hence `A/B<1.000001`. The displayed difference is not 2. Finally, if `k<=32`, then `min(K(A),K(B))=32>=k`, so `min K<k` is false; if `r<=7`, then `min omega=8>r`, so `min omega<=r` is false. ∎

Moreover `a=A/2,b=B/2` satisfy

`ab=69!/4`,  `gcd(a,b)=1`,

but `|a-b|!=1`. Thus even the exact product/coprimality portion of the original representation survives. The missing hypothesis is precisely consecutiveness. This witness is **not** a Diophantine counterexample: it does not satisfy `b-a=1`, and it says nothing about whether actual solutions populate the R3 residuals `U_k,V_r`.

The smaller R3 complement control at `n=4`, `(A,B)=(2,12)`, retains product `24` but has difference `10`; Theorem 5 adds high two-sided complexity and much sharper relative balance.

## 4. What the two relaxed countermodels localize

The two models exclude different shortcuts:

| Retained ingredients | What survives | What still fails |
|---|---|---|
| Full local blocks, exact (V2), consecutive factors `x-1,x+1`, `x^2<=4n!` | `(n,x,h)=(5,19,3)` | Product `h=1`; an `h=3` OR-branch remains |
| Exact product, coprime-after-halving, exact blocks/(V2) split, ratio `<1.000001`, both `K>=32`, both `omega>=8` | The `n=69` pair `(A,B)` | Additive difference two |

Hence an Archimedean bound merely restricting a relaxed local model to `O(sqrt(n!))` must exclude the positive odd heights `h>=3`; and a multiplicative balance estimate for arbitrary factor pairs must be supplemented by the exact additive equation. Neither statement is an asymptotic lower-bound argument about actual Brocard solutions.

## 5. Net R3 theorem budgets, with the corrected `e^n` factor

This section is conditional on R3's divisor lemmas and applies **only to actual solutions**, where both `d=x-eps` divide `n!`. Natural logarithms are used. The exact imported statements are:

- **R3-A:** if `n>=2`, `X>1`, and `X|n!`, then `X<=n^(K(X) pi(n))<=exp(3nK(X)/2)`;
- **R3-B:** if `X|n!`, `omega(X)<=r`, and `a>2` is a fixed integer, then `X<=n^(n/a)(ar+1)^(nr)`.

The first includes R3's stated Chebyshev upper estimate; the second includes its Legendre-exponent estimate `v_p(n!)<=n/(p-1)`. They are not applied to either relaxed countermodel as a pair. The fact that `20|120` in the `(5,19)` model does not create a contradiction: the resulting fixed-complexity cutoff is compatible with `n=5`.

If a sign has `K(d)<=u`, R3 Lemma A and `n!<=2d^2` give

`(n/e)^n<=2 exp(3nu)`,

and therefore the exact residual inequality

`Delta_K(n,u) := log n-1-(log 2)/n-3u <= 0`.          (BK)

If instead `omega(d)<=r`, then for each fixed integer `a>2`, R3 Lemma B gives

`(n/e)^n<=2 n^(2n/a)(ar+1)^(2nr)`,

and hence

`Delta_(a,r)(n) := (1-2/a)log n-1-(log 2)/n-2r log(ar+1) <= 0`.   (BR)

The `-1` in both residuals is the retained consequence of `(n/e)^n`; it prevents the rejected omitted-`e^n` algebra. Strictly positive residual excludes the corresponding restricted solution.

### Theorem 6 (exact nonconstant sufficient budgets; R3,M)

Let `Q(n),R(n)` be predetermined nonnegative integer functions.

1. If every actual solution with `n>N0` has a sign with `K(d)<=Q(n)`, and if

   `3Q(n) < log n-1-(log 2)/n` for every `n>N0`,

   then no actual solution has `n>N0`.

2. Fix an integer `a>2`. If every actual solution with `n>N0` has a sign with `omega(d)<=R(n)`, and if

   `2R(n) log(aR(n)+1) < (1-2/a)log n-1-(log 2)/n`

   for every `n>N0`, then no actual solution has `n>N0`.

**Proof.** In either case, the assumed sign applies only to that same solution. Monotonicity in `u` or `r` turns (BK)/(BR) into a nonpositive residual with `Q(n)` or `R(n)`, while the strict displayed inequality says precisely that this residual is positive, a contradiction. ∎

Theorem 6 is not uniform fixed-parameter coverage: `Q,R` may vary with `n`. It quantifies how much more than a fixed branch the current divisor estimates could use if a global cover were proved. For the fixed branch `Q(n)=k-1`, the inequality is exactly the logarithmic form of R3's fixed-`k` cutoff; for fixed `R(n)=r`, it is the same for R3's arbitrary-`a` bound. The first missing global statement **for these supplier estimates** is a common-sign cover by parameters inside these budgets (or a different theorem paying `U_k,V_r`). Nothing here proves such a cover or asserts that it is necessary for Brocard's problem.

## 6. Checks actually executed, scope, and residual obligation

Command run in this directory:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 exact_controls.py \
  > exact-controls.stdout 2> exact-controls.stderr
```

Final exit status is in `exact-controls.exitcode`: `0`; final stderr is empty. The script uses exact `factorial`, `isqrt`, integer factorization, gcd, divisibility, valuation, and cross-multiplication. It checks:

- the three known original controls `(4,5),(5,11),(7,71)` and the exact square scan `1<=n<=100`;
- `(5,19)` at odd height 3, both cofactor complexities, the `4n!` window, and the asymmetric divisor facts `18∤120`, `20|120`;
- all family instances `4<=n<=20`, `t in {1,3,5,101}`, plus the `(4,13,h=7)` instance;
- both adverse 2-adic controls and the R3 complement/sign controls;
- every assertion of Theorem 5, including full factorizations, `AB=69!`, both gcd statements, `ab=69!/4`, difference, and the exact rational ratio;
- the complete finite odd-height scan `4<=n<=100`, odd `1<=h<=101`, which has 22 hits; its only `h=1` hits are the three known original solutions and its only `h=3` hit is `(5,3,19)`.

This scan is finite and has no asymptotic scope. The first draft's incorrect assertion that both `18` and `20` fail to divide `120` failed an assertion; its stdout/stderr are retained as `exact-controls.failed-01.*`. The assertion and board note were corrected before the successful run.

No Lean file was authored or compiled. No new external theorem, ABC assumption, heuristic probability, or variable-`S` fixed-`S` import is used. No exhaustive search for an actual cofactor residual is claimed.

**Residual obligation.** On actual solutions, prove uniform fixed-`k` or fixed-`r` coverage of the existential sign, or supply the separate global Archimedean bound requested in the brief. Equivalently for the present supplier map, pay the unpaid AND-populations `U_k` or `V_r`; the relaxed models in Sections 2–3 cannot themselves pay or disprove anything on that original population. Brocard's problem remains OPEN.
