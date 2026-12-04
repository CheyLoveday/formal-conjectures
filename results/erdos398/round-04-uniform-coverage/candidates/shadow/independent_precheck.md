# Erdős 398 R4 shadow: independent pre-primary mathematical countercontrol

## Phase boundary and scope

This note and its executable control were completed before inspecting any file under the primary cohort root `.ultramath/smx7qu942/`. No primary artifact, report, or board assertion is used below. The only mathematical source read was the permitted frozen R3 synthesis, SHA-256 `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`; the following proofs are re-derived directly from the displayed equations.

Write `N=n!`, `K(d)=max_p v_p(d)`, and `omega(d)=#{p:p|d}` (the final report will typeset omega as `ω`). This note distinguishes three populations:

* **Exact solutions:** `n>=4`, `y>0`, and `y^2-1=N`.
* **Local candidates:** all odd full-prime-block conditions and the exact 2-adic split hold, and `N | y^2-1`; equality is not required.
* **All-subsets divisor candidates:** the prime-block product and 2-adic allocation hold, but the consecutive/difference condition is not required.

A countermodel to either relaxed population is not a Diophantine counterexample to Brocard's equation. Its purpose is to identify a premise that a proposed shortcut must add.

## 1. Common-witness/prime-block derivation

For an exact solution, `x` is odd. Put `a=(x-1)/2` and `b=(x+1)/2`. Then

    b-a=1, gcd(a,b)=1, ab=N/4.                              (C)

Conversely, positive consecutive `a,b` with `ab=N/4` reconstruct `x=a+b` and `x^2-1=N`.

Let `s=v_2(N)` and let `O=N/2^s=prod_j p_j^{e_j}`. Coprimality and consecutive parity give

    {v_2(x-1),v_2(x+1)}={1,s-1},                              (V2)

and each full odd block `q_j=p_j^{e_j}` divides exactly one of `x-1` and `x+1`. For a subset `J`, put `S=prod_{j in J}q_j`, `T=O/S`. The two possible sign cofactors are, in either order,

    A=2S, B=2^(s-1)T, AB=N, gcd(A,B)=2.                       (D)

After division by two, `U=S` and `V=2^(s-2)T` are coprime, have `UV=N/4`, and reconstruct (C) exactly when `|U-V|=1`, equivalently `|A-B|=2`. This gives a common witness for the block allocation, V2, and (C); it does not upgrade a prime-wise or high-2-adic sign to both analytic signs.

Exact positive controls `(n,x)=(4,5),(5,11),(7,71)` were checked. At `(5,11)`, `x-1=10` is squarefree while `x+1=12` is not; hence an existential-squarefree conclusion cannot be upgraded to both signs. At `(4,5)`, `omega(x-1)=1` and `omega(x+1)=2`, giving the analogous few-prime sign control.

## 2. General local-product control

**Lemma 1 (explicit general arithmetic control).** For every `n>=4`, the integer

    y=N/2+1

is a local candidate but not an exact solution. More precisely:

* every odd full block `q_j` divides `y-1`;
* `v_2(y-1)=s-1` and `v_2(y+1)=1`;
* `N | y^2-1`, with `(y^2-1)/N=N/4+1>1`.

**Proof.** Since `y-1=N/2`, its odd part contains every `q_j` and its 2-adic valuation is `s-1`. Also `y+1=N/2+2=2(N/4+1)`; because `s>=3`, `N/4` is even and the factor in parentheses is odd. Finally

    y^2-1=(N/2)(N/2+2)=N(N/4+1),

which is strictly greater than `N`. ∎

At `n=4`, this gives `N=24`, `y=13`, `(y-1,y+1)=(12,14)`, the valuations `(2,1)`, block `3|12`, and `y^2-1=7*24`, not `24`. This meets every hypothesis of the *local-congruence/product-divisibility shortcut* and refutes its sufficiency for exact reconstruction. It does not meet `y^2-1=N` and therefore says nothing against an actual-solution-only theorem.

## 3. General obstruction to fixed-k/r coverage from local data alone

**Lemma 2 (all fixed parameters defeated in the local population).** Fix any integers `k>=2` and `r>=1`. For every sufficiently large `n`, there is an odd `y>N` satisfying all odd full-block conditions, (V2), and `N|y^2-1`, but

    K(y-eps)>=k and omega(y-eps)>r for both eps in {+1,-1},
    y^2-1>N.

**Construction.** Take `2r+2` odd primes `p<=n/k`; this is possible once `pi(n/k)-1>=2r+2`. Each has

    v_p(N)>=floor(n/p)>=k.

Partition them into two sets `P_-` and `P_+`, each of size `r+1`. Impose simultaneous CRT congruences modulo `N`:

* `y ≡ 1+2^(s-1) (mod 2^s)`;
* `y ≡ 1 (mod q_p)` for blocks assigned to `P_-`;
* `y ≡ -1 (mod q_p)` for blocks assigned to `P_+`;
* either sign, say `+1`, for every unassigned odd block.

Let `y_0` be the least nonnegative residue and set `y=y_0+N`. The modulus addend preserves every residue. The chosen 2-adic residue gives exactly `v_2(y-1)=s-1` and `v_2(y+1)=1`. Thus all local conditions and `N|y^2-1` hold. The selected blocks force both values of `K` to be at least `k` and both values of `omega` to be at least `r+1`. Since `y>N`, necessarily `y^2-1>N`. ∎

This refutes, for every fixed `(k,r)`, the shortcut lemma that local block/V2/product-divisibility data guarantee some bounded-complexity sign. It does **not** refute uniform coverage on exact solutions: the equality `y^2-1=N` is the one additional exacting hypothesis, and this construction deliberately fails it.

**Exact instantiation at `n=12`.** The script uses `P_-={3,7}`, `P_+={5,11}` and obtains

    y_0=460712449, y=939714049,
    y-1=2^9*3^5*7*13*83,       (K,omega)=(9,5),
    y+1=2*5^2*11*1708571,       (K,omega)=(2,4),
    (y^2-1)/12!=1843548109.

Every local hypothesis holds and exact equality fails.

## 4. Near-square-root all-subsets control at n=50

The script enumerates all `2^14=16384` odd-block subsets `S` in (D), minimizes `max(A,B)/min(A,B)` by exact integer cross-multiplication, and finds

    lo = 174326396188163495479457232191488,
    hi = 174466368070187009338050292968750,
    lo*hi=50!, lo<=sqrt(50!)<=hi, hi/lo<1001/1000,
    hi-lo=139971882023513858593060777262>2.

Their exact factorizations are

    lo=2^46*11^4*17^2*19^2*23^2*37*41*43*47,
       (K,omega)=(46,9),
    hi=2*3^22*5^12*7^8*13^3*29*31,
       (K,omega)=(22,7).

Thus even exact complementary block allocation, exact product `N`, and a 0.1%-relative near-square-root condition do not, at this `n`, make either cofactor `K<22` or `omega<7` (for the respective stated bound interpretations). The only missing exact-solution condition here is the consecutive/difference condition. This is a finite relaxed-divisor control, not an infinite family and not a Diophantine counterexample.

## 5. Archimedean linear-form shortcut: exact required margin

Suppose an all-subsets candidate is an exact solution. With coprime consecutive `U,V` as in section 1, let `m=min(U,V)` and define the nonnegative linear form in block logarithms

    Lambda=|log(U/V)|=log((m+1)/m).

Since `m(m+1)=N/4`, elementary logarithm inequalities give

    1/(m+1)<=Lambda<=1/m,
    m<sqrt(N)/2<m+1,
    Lambda < 2/(sqrt(N)-2)                            (n>=4).

Consequently, a proposed uniform lower-bound proof must actually establish a bound `B_n` valid for this same solution and prove, eventually,

    B_n >= 2/(sqrt(n!)-2)                             (R)

(with strictness tracked as needed) to obtain a contradiction. The number and heights of the prime-block logarithms vary with `n`; quoting an S-unit or Baker conclusion without making its `B_n` explicit and proving (R) supplies no global Archimedean bound. Taking absolute value also loses which analytic sign and which side was high-2-adic; those must be recovered separately if used downstream. No claim is made here that every possible Baker/S-unit method fails: (R) is the precise unanswered comparison.

## 6. Executed controls and limitations

Command run in this shadow directory:

    PYTHONDONTWRITEBYTECODE=1 python3 independent_precheck.py \
      > independent_precheck.stdout 2> independent_precheck.stderr

The exit status is retained in `independent_precheck.exitcode`. Exact integer arithmetic only is used; no floating point, external package, imported member code, or network result is an ingredient. The checks cover:

* Lemma 1 computationally for every `4<=n<=30`, plus its general algebraic proof above;
* exact positive and negative predicate controls, including the three known solutions and `(6,5)`;
* the displayed `n=12` CRT witness and all its asserted memberships/factorizations;
* all `16384` subset candidates at `n=50`, with exact minimization and endpoint/product/ratio/difference checks.

No exhaustive search for actual solutions beyond these displayed checks is claimed. No global fixed-k/r coverage, no global Archimedean upper bound on `n`, and no solution of Brocard's problem is established. The residual obligation remains a bridge valid under the exact product **and** consecutive hypotheses, with constants independent of the solution.
