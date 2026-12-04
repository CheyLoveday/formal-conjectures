# Erdős 398, Round 4 — Route D: complete blocks, the 2-adic split, and an exact no-go

## 0. Status and exact scope

This artifact proves a new uniform **conditional few-prime bound**, sharper than the fixed-\(r\) bound in the supplied R3 synthesis, and gives explicit countermodels to two natural 2-adic dissociation shortcuts. It does **not** prove fixed-\(k\) or fixed-\(r\) coverage, does not give a global Archimedean bound for all solutions, and does not solve Brocard's problem.

Throughout, \(n,x\) are positive integers satisfying
\[
(B)\qquad n!+1=x^2.
\]
For an integer \(d>1\), \(\omega(d)\) is its number of distinct prime divisors. The main result is Theorem 1:
\[
\boxed{\quad n\ge4\ \Longrightarrow\ \text{for each sign separately,}\quad
 n<11\,3^{\omega(x-\varepsilon)-1}\quad(\varepsilon\in\{1,-1\}).\quad}
\]
The universal-sign statement is proved directly, not upgraded from an existential sign. Consequently, if some sign has \(\omega(x-\varepsilon)\le t\), then \(n<11\,3^{t-1}\). This is a solution-dependent complexity parameter in the displayed inequality, **not** a claim of uniform coverage.

An exact search then gives conditional classifications through \(t=7\). The two-adic computation also proves the scoped finite statements in §5 and supplies counterexamples meeting every hypothesis of the named, relaxed lemmas. No finite domain is extrapolated to an asymptotic claim.

### Frozen inputs read

* `results/erdos398/round-04-uniform-coverage/brief.md`, actual SHA-256 `fe35d2dd45820c5141285fb94bb5943f6d2dfd95669e9b776c9ff550af5f1b80`.
* `results/erdos398/round-03-synthesis/candidates/m1/synthesis.md`, SHA-256 `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`.
* The rejected R3 m2 disposition, SHA-256 `89dda863b7792cf6616369fbcc5324373dd20f6e98350bf0c7a8d55cd4277d2a`. Its rejected algebra is not reused.
* The bounded-round and bottleneck skills named in the task. Only their source-preserving gap/adverse-control method is used.

The source hashes are retained in `source-input-hashes.txt`. All algebra below is independently derived. In particular, the \(e^n\) factor is retained explicitly in (7), rather than repeating the rejected R3 m2 clearing error.

## 1. The same-witness complete-block and all-subsets forms

Let \(n\ge4\), and put \(s=v_2(n!)\). Since \(x\) is odd and \(\gcd(x-1,x+1)=2\),
\[
\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}. \tag{1}
\]
For an odd prime \(p\), write its **complete factorial block** as
\[
q_p=q_{p,n}:=p^{e_p},\qquad e_p:=v_p(n!).
\]
An odd prime cannot divide both \(x-1\) and \(x+1\). Thus, for either cofactor \(d=x-\varepsilon\), its odd part is a product of complete blocks: there are a set \(J\) of odd primes and \(u\in\{1,s-1\}\) such that
\[
 d=2^u\prod_{p\in J}q_p. \tag{2}
\]
The exponent is exactly \(e_p\), not merely an upper bound on an arbitrary divisor. Also \(r:=|J|=\omega(d)-1\), because \(d\) is even.

For the subset formulation, let \(p_1,\ldots,p_m\) be all odd primes at most \(n\), and put
\[
 O=n!/2^s=\prod_{j=1}^m q_{p_j},\qquad h=s-2\ge1.
\]
For \(J\subseteq\{1,\ldots,m\}\), define
\[
 S_J=\prod_{j\in J}q_{p_j},\qquad T_J=O/S_J,\qquad
 A_J=2S_J,\quad B_J=2^{s-1}T_J. \tag{3}
\]
Then \(A_JB_J=n!\), and solutions for this \(n\) are precisely the subset candidates with \(|A_J-B_J|=2\). Equivalently,
\[
 \boxed{|S_J-2^hT_J|=1.} \tag{4}
\]
The reconstructed witness is \(x=(A_J+B_J)/2\). In particular, every solution gives the necessary 2-adic target condition
\[
 S_J\equiv+1\ \text{or}\ -1\pmod{2^h}. \tag{5}
\]
The converse from (5) to (4) is false; §5.2 gives an explicit \(n=8\) countermodel. The empty subset always satisfies (5) with \(S=1\), but never (4) for \(n\ge4\), since \(2^hO=n!/4\ge6\).

These are alternative presentations of the same original witness and signs. No new solution population is introduced.

## 2. A uniform size bound for one complete block

**Lemma 1.** For every \(n\ge1\) and odd prime \(p\le n\),
\[
 q_{p,n}\le 3^{n/2}. \tag{6}
\]

**Proof.** Legendre's formula and a geometric series give
\[
 e_p=\sum_{i\ge1}\left\lfloor n/p^i\right\rfloor
 \le \sum_{i\ge1}n/p^i=n/(p-1).
\]
For every odd \(p\ge3\),
\[
 p^2\le 3^{p-1}.
\]
Indeed, there is equality at \(p=3\). If it holds at an odd \(p\ge3\), then
\((p+2)^2\le(5/3)^2p^2<9p^2\), and multiplying the induction hypothesis by \(9\) proves it at \(p+2\). Hence
\[
 p^{1/(p-1)}\le 3^{1/2},\qquad
 q_{p,n}=p^{e_p}\le p^{n/(p-1)}\le3^{n/2}.
\]
This includes the low blocks; the worst uniform comparison is \(p=3\). \(\square\)

The proof does not choose \(p\) or \(n\) after seeing a hypothetical solution.

## 3. The sharper few-prime theorem

Two elementary inequalities are used. First, for \(d=x-1\) and \(x\ge3\),
\[
 n!=d(d+2)\le2d^2;
\]
for \(d=x+1\), likewise \(n!=(d-2)d\le2d^2\). Second, the \(n\)-th term of the exponential series shows
\[
 e^n\ge n^n/n!,\qquad\text{so } n!\ge(n/e)^n.
\]
Finally, \(s<n\) by the same geometric-series argument, hence \(s\le n-1\) because \(s\) is an integer. Therefore the high 2-adic exponent satisfies \(s-1\le n-2\).

**Theorem 1.** Let \(n\ge4\) satisfy (B), choose either sign, and put \(R=\omega(x-\varepsilon)\ge1\). Then:

* on the high 2-adic side \(v_2(x-\varepsilon)=s-1\),
  \[
   n<4e\,3^{R-1}<11\,3^{R-1};
  \]
* on the low 2-adic side \(v_2(x-\varepsilon)=1\),
  \[
   n\le e\,8^{1/n}3^{R-1}\le e\,8^{1/4}3^{R-1}<5\,3^{R-1}.
  \]
In particular, unconditionally on the side,
\[
 \boxed{n<11\,3^{R-1}.} \tag{7}
\]

**Proof.** Put \(d=x-\varepsilon\) and \(r=R-1\). By (2) and Lemma 1,
\[
 d\le2^u3^{nr/2},\qquad u\in\{1,s-1\}.
\]
On the high side \(u=s-1\le n-2\), so
\[
 (n/e)^n\le n!\le2d^2
 \le2^{2n-3}3^{nr}.
\]
Clearing **with the \(e^n\) factor present** gives
\[
 n^n\le e^n2^{2n-3}3^{nr},
\]
and taking the positive \(n\)-th root yields
\[
 n\le e\,2^{2-3/n}3^r<4e\,3^r.
\]
The standard series enclosure \(e<11/4\) gives \(4e<11\).

On the low side \(u=1\), so instead
\[
 (n/e)^n\le n!\le2d^2\le8\,3^{nr},
\]
and therefore \(n\le e\,8^{1/n}3^r\). Since \(n\ge4\),
\(8^{1/n}\le8^{1/4}\). The rational checks \(8\cdot11^4<20^4\) and \(e<11/4\) show
\[
 8^{1/4}<20/11,\qquad e\,8^{1/4}<5.
\]
This proves both cases. \(\square\)

The exact rational enclosure used by the checker is
\[
 e<\sum_{j=0}^{10}1/j!+12/(11\cdot11!)
 =1193556233/439084800<11/4.
\]
The tail is bounded by \((1/11!)\sum_{t\ge0}12^{-t}\). No decimal approximation is load-bearing.

### Immediate quantified consequences

For every solution and each sign separately, taking logarithms in (7) gives
\[
 \omega(x-\varepsilon)>1+\log_3(n/11). \tag{8}
\]
More usefully for an adverse coverage test, for every fixed integer \(t\ge1\),
\[
 n\ge11\,3^{t-1}\quad\Longrightarrow\quad
 \omega(x-1)>t\ \text{and}\ \omega(x+1)>t. \tag{9}
\]
Thus no fixed-\(t\) existential-sign upper bound can cover a solution beyond that threshold.

If the original solution population is unbounded in \(n\), then **no fixed \(t,N_0\)** can have the requested property that every solution with \(n>N_0\) has a sign with \(\omega(x-\varepsilon)\le t\). Equivalently, if such fixed-\(t\) coverage did hold, every solution whatsoever would satisfy
\[
 n\le\max\{N_0,11\,3^{t-1}\},
\]
so coverage would force a global finite range. This is a quantitative no-go for using a fixed-\(t\) branch on an unbounded population, not a proof that the actual population is unbounded or bounded.

For comparison at the same total \(\omega=1\), the selected stronger R3 arbitrary-\(a\) cutoff was \(n\le1957\); Theorem 1 gives \(n<11\). This comparison is against the supplied R3 artifact, not a claim of priority over all literature.

## 4. Exact conditional classifications for \(t\le7\)

For a fixed \(t\ge1\), Theorem 1 and the existential-sign hypothesis imply
\[
 (B)\ \land\ \exists\varepsilon\in\{\pm1\}:\omega(x-\varepsilon)\le t
 \quad\Longrightarrow\quad n<11\,3^{t-1}. \tag{10}
\]
For \(1\le t\le7\), the right side is at most \(11\,3^6=8019\). The independent exact square test covered every positive \(n\le8018\), finding precisely
\[
(4,5),\ (5,11),\ (7,71).
\]
Their smallest one-sign values of \(\omega\) are respectively \(1,2,2\). Consequently:
\[
\boxed{(B)\ \land\ \exists\varepsilon:\omega(x-\varepsilon)\le1
 \iff (n,x)=(4,5),} \tag{11}
\]
and, for each **fixed** \(t\in\{2,3,4,5,6,7\}\),
\[
\boxed{(B)\ \land\ \exists\varepsilon:\omega(x-\varepsilon)\le t
 \iff (n,x)\in\{(4,5),(5,11),(7,71)\}.} \tag{12}
\]
The equivalences use the proof of (10) for \(n>8018\) and the retained exact enumeration for \(n\le8018\), with \(n=1,2,3\) included in that enumeration. This preserves the original solution population and existential sign. It is neither an unrestricted classification nor uniform fixed-\(t\) coverage.

## 5. The 2-adic surviving family and adverse countermodels

### 5.1 Exhaustive finite result

For every \(4\le n\le150\), the checker enumerated **all** subset products satisfying (5) by meet-in-the-middle. For each hit it used the exact integer \(S_J\), not only its residue, and tested (4). A separate direct all-subsets implementation agreed for every \(4\le n\le40\). The results are:

| Domain | Target subsets (5) | Nonempty target subsets | Exact subsets (4) |
|---|---:|---:|---:|
| \(n=4\) | 2 | 1 | 1 |
| \(n=5\) | 4 | 3 | 1 |
| \(n=6\) | 4 | 3 | 0 |
| \(n=7\) | 8 | 7 | 1 |
| \(n=8\) | 2 | 1 | 0 |
| every \(9\le n\le150\) | exactly 1 (empty) | 0 | 0 |

The three exact candidates reconstruct \((4,5),(5,11),(7,71)\). Across \(4\le n\le150\), there are \(162\) target subsets, \(15\) nonempty ones, and \(3\) exact ones. This is only a computation on the stated domain.

The complete residue-collision enumeration for \(4\le n\le70\) found collisions exactly at
\[
 n\in\{4,5,6,7,15,19\}.
\]
This, too, is not extended beyond \(70\).

### 5.2 Countermodel: target congruence does not imply the size condition

Consider the named relaxed lemma: “If \(S_JT_J=O\) and \(S_J\equiv\pm1\pmod{2^h}\), then \(|S_J-2^hT_J|=1\).” It is false at \(n=8\). Here
\[
 s=7,\ h=5,\ O=315,\qquad q_3=9,\ q_5=5,\ q_7=7.
\]
Take \(J=\{3,7\}\). Then
\[
 S_J=9\cdot7=63\equiv-1\pmod{32},\qquad T_J=5,
\]
and \(S_JT_J=315=O\), but
\[
 |S_J-2^hT_J|=|63-32\cdot5|=97\ne1.
\]
Thus it meets every relaxed congruence/product hypothesis and fails only the required size condition. Moreover, all eight subset residues at \(n=8\) are distinct. Hence even global residue injectivity at this \(n\) would not repair the relaxed lemma. This is an algebra countermodel, not a Diophantine counterexample to (B).

### 5.3 Countermodel: complete-block subset residues need not be dissociated

Consider the named injectivity lemma: “For every \(n\), distinct subsets \(J\) give distinct residues \(S_J\bmod 2^h\).” It is false at \(n=15\), where
\[
 h=9,\quad q_5=125,\quad q_7=49,\quad q_{13}=13.
\]
The singleton \(J=\{5\}\) and the different subset \(L=\{7,13\}\) satisfy
\[
 S_L-S_J=49\cdot13-125=637-125=512=2^9.
\]
Therefore \(S_L\equiv S_J\pmod{2^9}\), although \(S_L\ne S_J\). Both use complete factorial blocks, including low primes. So the proposed global dissociation premise is false, not merely unproved. At the same \(n=15\), the only \(\pm1\) target subset is empty: injectivity and target uniqueness are genuinely different properties.

### 5.4 Sign and product controls

The checker also retains the following guards:

* \((n,x)=(5,11)\): \(x-1=10\) is squarefree, while \(x+1=12=2^2\cdot3\) is not. No both-sign \(K\)-restriction is inferred.
* \((4,5)\): \(\omega(x-1)=1\), but \(\omega(x+1)=2\).
* \((7,71)\): \(71\bmod15=11\), neither \(1\) nor \(-1\); componentwise prime-power signs cannot be replaced by one sign at arbitrary composite modulus.
* \(n=6,x=5\): \((x-1)(x+1)=24\ne720=6!\); local gcd/congruence algebra without the product/size condition does not reconstruct a solution.

## 6. Dependency labels, actual checks, and the first residual obligation

### Dependencies

* **M1 (self-contained):** §1, the same-witness block and subset algebra.
* **M2 (self-contained):** Lemma 1 and Theorem 1, using only Legendre's sum, two finite/infinite geometric comparisons, and one term of the exponential series.
* **C1 (executed):** `route_d_controls.py`, standard-library exact integer and `Fraction` arithmetic; the classifications in §4 also depend on C1.
* **C2 (executed):** the independent direct-subset cross-check and collision enumerator within C1.
* **No imported analytic premises:** no ABC, uniform boundedness assumption, Baker/Pillai/S-unit theorem, fixed-\(S\) conclusion, prime-gap theorem, or heuristic probability is used.

“New” here means absent from and sharper than the supplied R3 derivation; no literature-priority claim is made.

### Actual command and domains

Run from `.ultramath/smx7qu942/m4`:
```sh
if PYTHONDONTWRITEBYTECODE=1 python3 -u route_d_controls.py \
  > route_d_controls.stdout 2> route_d_controls.stderr; then
  status=0; else status=$?; fi
printf '%s\n' "$status" > route_d_controls.exitcode
```
The final run exited `0`; stderr is empty. The actual retained checks are:

1. rational constant inequalities and complete-block checks for \(4\le n\le150\);
2. exhaustive \(p^2\le3^{p-1}\) checks for odd \(3\le p\le9999\) (supporting, not replacing, the induction proof);
3. meet-in-the-middle versus direct subset enumeration for \(4\le n\le40\);
4. all modular target subsets and exact difference tests for \(4\le n\le150\);
5. all subset residue collisions for \(4\le n\le70\);
6. exact factorial-square tests for every positive \(n\le8018\);
7. factorizations, complete-block identities, Theorem 1 inequalities, and all adverse controls above.

The retained stdout contains every table value used here. Final SHA-256 values are in `SHA256SUMS.txt`.

### First missing global statement and stopping point

The useful new inequality goes in the **opposite** direction to coverage: it bounds \(n\) in terms of the complexity of either cofactor, hence bounds complexity from below in terms of \(n\). It does not produce a solution-independent upper bound on complexity. In subset language, the still-missing statement is a fixed \(t,N_0\) such that every large original solution has an exact target survivor (4) with at most \(t-1\) odd blocks on one side. Residue membership (5) alone is insufficient by §5.2, and assuming global subset injectivity is impermissible by §5.3.

The observed empty-only target family for \(9\le n\le150\) is not established beyond \(150\). Proving it for all large \(n\) would preclude all large original solutions, not prove coverage. Conversely, finding more target or collision patterns at larger \(n\) would not by itself produce an exact consecutive-factor solution. The first global obligation therefore remains exactly at uniform upper cofactor complexity (or a separate Archimedean bound), and no such statement is asserted here.

No Lean file was authored or compiled; no external computation was replayed; no canonical, campaign, ledger, review, admission, release, or other member file was edited. Brocard's problem remains OPEN.
