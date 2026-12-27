# Support-sensitive AP counting: exact cross-gap bounds and their limit

## Outcome

I did **not** prove or refute Green 37, improve the Katz–Tao exponent, or supply `E_k -> 1`.  The new result here is a self-contained cross-gap pair-counting lemma for every AP cover.  It gives both a simple harmonic bound and a smooth/rough-factorization bound whose coefficient is asymptotic to a constant multiple of `k^2/log k`, as well as a stronger exact divisor-priority form.  It leaves the exponent at `1/2`; the remaining obligation is a higher-order mechanism, not further optimization of these pair weights.

The support-sensitive Fourier reduction and its obstruction are also recorded.  They explain why ordinary AP counts, Gowers norms, or the cardinality of the common-difference support do not by themselves supply the required vanishing deficit.

## 1. A master cross-gap lemma (own deduction)

Let `k >= 2`, and let `A` be a `k`-AP cover of `[N]`.  Choose one start `a_d` for each `d in [N]`, so

```
P_d = {a_d + j d : 0 <= j < k} subset A.
```

Suppose that for each `g=1,...,k-1` we are given `D_g subset [N]` and that the sets `g D_g = {g d : d in D_g}` are pairwise disjoint.  Then

```
                 k-1
 binom(|A|,2) >= sum (k-g) |D_g|.                              (1)
                 g=1
```

**Proof.**  For each `g`, `d in D_g`, and `0 <= j < k-g`, form

```
 Q(g,d,j) = (a_d+j d, a_d+(j+g)d) in A^2.
```

Its two coordinates are strictly increasing.  For fixed `g`, all these pairs are distinct: equality of two pairs gives `g d=g d'`, hence `d=d'`; the selected start is then the same, and equality of the first coordinates gives `j=j'`.  The difference of the two coordinates is `g d`.  Consequently, pairs associated with different `g` cannot coincide, because the sets `g D_g` are disjoint.  There are `k-g` values of `j` for each `d`, proving (1).  QED.

The disjointness here is genuine cross-gap bookkeeping, not an average of separate gap estimates.

## 2. Two explicit choices

### 2.1 Disjoint difference bands

Take

```
 D_g = {d in Z : (g-1)N/g < d <= N}.
```

Then `|D_g|=ceil(N/g)` and `g D_g` lies in `((g-1)N,gN]`, so the bands are disjoint.  Substitution into (1) gives

```
                 k-1
 binom(|A|,2) >= sum (k-g) ceil(N/g)                           (2)
                 g=1
              >= N (k H_{k-1}-k+1).                            (3)
```

Equivalently, with `C_k=k H_{k-1}-k+1`,

```
 m(N,k) >= (1+sqrt(1+8 C_k N))/2.                               (4)
```

For `k=2`, this is the old bound.  For `k=3,4,5`, the coefficients `C_k` are respectively `5/2`, `13/3`, and `77/12`.  Since `C_k = k(log k+gamma-1)+O(log k)`, (3) improves the previous `(k-1)N` pair lower bound by a factor asymptotic to `log k`.  It does not change the power of `N`.

### 2.2 Stronger divisor-priority form

For a positive integer `delta`, define

```
 g_{N,k}(delta) = min {g in {1,...,k-1} : g | delta and delta/g <= N},
```

when such a `g` exists.  If no such `g` exists, use the convention `(k-g_{N,k}(delta))_+=0`; otherwise the displayed parenthesis is already positive.  Choose `d=delta/g` and put it in `D_g`.  Each eligible `delta` occurs exactly once, so the sets `g D_g` are disjoint.  The master lemma therefore yields the exact computable bound

```
 binom(|A|,2) >= sum_{delta>=1} (k-g_{N,k}(delta))_+.           (5)
```

Only `delta <= (k-1)N` contribute.  This is at least as strong as (2): if `delta=g d` occurs in the band construction, then `g=ceil(delta/N)` is the smallest possible admissible gap, so the same pair family occurs in (5).  The priority rule additionally covers band values for which `ceil(delta/N)` does not divide `delta` but a larger admissible divisor does.

### 2.3 Smooth/rough factorization: a quadratic-up-to-log coefficient

Put `K=k-1`, let `p` denote primes, and define

```
 R_K = product_{p<=K} p,       rho_K = product_{p<=K}(1-1/p),
 D = {d in [N] : gcd(d,R_K)=1}.
```

Take the same `D_g=D` for every `g=1,...,K`.  The sets `gD` are pairwise disjoint.  Indeed, every `d in D` has no prime factor at most `K`, so in an equality `g d=g' d'`, unique factorization identifies `g` and `g'` as the `K`-smooth parts of the same integer; then `d=d'` as well.  The master lemma gives

```
 binom(|A|,2) >= |D| sum_{g=1}^{k-1}(k-g)
               = (k(k-1)/2) |D|.                              (6)
```

The set `D` is periodic modulo `R_K`, with `phi(R_K)=rho_K R_K` elements per period.  Consequently `|D|=rho_K N+O_k(1)`, and for each fixed `k`, as `N -> infinity`,

```
 binom(m(N,k),2) >= (rho_{k-1}+o_N(1)) (k(k-1)/2) N.           (7)
```

Mertens' prime-product theorem says `rho_K ~ e^{-gamma}/log K`.  Thus the pair coefficient in (7) is asymptotic to `e^{-gamma} k^2/(2 log k)`, stronger for large `k` than the harmonic bound (3).  One may take the maximum of (2), (5), and (6); their relative sizes for small `k` vary.  The power of `N` remains `1/2`, and no interchange of the fixed-`k` limit with `k -> infinity` is needed for this coefficient statement.

## 3. Why ordinary positive AP/Fourier counts do not improve the exponent

Let

```
 T_k(A;d) = # {a : a,a+d,...,a+(k-1)d in A}.
```

A cover means `T_k(A;d) >= 1` for every `d<=N`.  For arbitrary nonnegative weights `w_d`,

```
 sum_{d<=N} w_d <= sum_{d<=N} w_d T_k(A;d)
                  <= (max_{d<=N} w_d) |A|^2,                   (8)
```

because a `k`-AP is determined by its first two terms.  But `sum w_d <= N max w_d`, so no choice of nonnegative weights makes (8) stronger than the unweighted `N <= |A|^2`.  In particular, a zero-frequency estimate based only on the total weighted AP count cannot improve even the elementary exponent.

More generally, define the common-difference support

```
 D_k(A) = {d != 0 : T_k(A;d) >= 1}.
```

A cover says `[N] subset D_k(A)`.  Long progressions also give the exact dilation relations

```
 j D_k(A) subset D_3(A),       1 <= j <= floor((k-1)/2),       (9)
```

by taking positions `0,j,2j`.  For a cover, `D_3(A)` consequently contains `j[N]` for all these `j`.  This still gives no exponent gain from support cardinality alone: their union is contained in `[JN]`, where `J=floor((k-1)/2)`, so it has size at most `JN`, only a fixed-`k` factor larger than `N`.

These are adverse controls on support-only estimates, not impossibility statements about all Fourier or higher-order methods.  A successful method must use relations between different selected progressions, or genuinely signed/conditional information, rather than only `T_k` or `|D_k(A)|`.

## 4. Sourced context (not used in the proof above)

Erdos Problem #1097 asks precisely for the maximum size of `D_3(A)` in terms of `|A|`.  The authoritative problem page records its equivalence to Bourgain's restricted sums–differences question and records exponent bounds, including the falsehood of the naive `O(|A|^{3/2})` guess:

- https://www.erdosproblems.com/1097

This is literature context, not a theorem reproved here and not an ingredient in (1)–(9).  The page was last edited in December 2026 and also links newer claimed records; I make no independent verification claim for those newer records.

## 5. Quantifiers, checks, and remaining obligation

- The finite inequalities (1)–(6), (8), and (9) hold for every finite integer AP cover, every `N`, and every fixed `k>=2`; (7) has the displayed fixed-`k`, `N -> infinity` limit.  No endpoint or limit interchange is used.
- The consequences (4) and (7) have the form `m(N,k) >= const * sqrt(B_k N)` for a `k`-dependent coefficient `B_k`.  Thus they leave the lower exponent at `1/2`, below `1/alpha`, and say nothing toward the required `1-c_k -> 1`.
- Combining these bounds with the Katz–Tao transport only means taking the better of two bounds; it does not improve the transport constant.
- `verify_pair_count.py` checks the exact band, rough-factorization, and divisor-priority pair injections for 3,740 finite selected-AP instances, including exhaustive small start choices and random negative/nonmonotone starts.  It passed.  These computations are controls, not part of the universal proof or an asymptotic argument.
- No averaging certificate is claimed.  The gains in (2) and (6) come respectively from disjoint difference bands and unique smooth/rough factorization, but both are confined to pairs of points.

**First remaining obligation:** find a higher-order identity involving several selected progressions (or a signed conditional-entropy identity) whose output cannot already be bounded by a pair count or a weighted average.  Any such identity must be checked against the dilation obstruction (9) and the fixed-`k`, `N -> infinity` quantifier order.  Until then, this route supplies only a constant-factor sharpening and leaves Green 37 entirely open.
