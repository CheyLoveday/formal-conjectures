# Erdős 398 R3: common-witness synthesis and adversarial coverage audit

## 0. Result and status

This is a **scoped conditional synthesis, not a proof of Brocard's problem**.
The unrestricted target
`{n | exists m, n! + 1 = m^2} = {4,5,7}` remains open and the canonical file
was not edited. No ABC assumption is used.

Dependency labels used below are:

* **[R1-partial]** the preserved R1 proof, accepted only as partial
  mathematical evidence and never ingested;
* **[R2-a8]** R2 `smx7fgh1w/m1`, accepted for its $a=8$ conditional bound,
  exact square search through 1999, and all-subsets machine through 29;
* **[R2-selected]** R2 `smx7fgh1w/m2`, normalized/applied only for its bounded
  card; its native assurance remains NOT_RUN and it is not a Brocard admission;
* **[Derivation]** a proof supplied in this note;
* **[Control]** an assertion checked by my standalone `control.py` in the
  explicitly listed finite range, or by exact rational arithmetic there.

The exact source hashes I read are retained in `source-hashes.txt`; all five
match the brief. The monitor is separate observational evidence, not an
independent-code or admission claim.

## 1. One original witness: coprime, odd-prime, and 2-adic invariants

Let $n\ge1$ and $x>0$ satisfy
$$n!+1=x^2.\tag{B}$$
Negative integer $x$ is handled by $|x|$. For $n\ge4$, $x$ is odd. Put
$$a=\frac{x-1}{2},\qquad b=\frac{x+1}{2},\qquad s=v_2(n!).$$
Then, for this **same pair $(n,x)$**,
$$b-a=1,\qquad ab=n!/4,\qquad \gcd(a,b)=1.\tag{N}$$
Conversely, positive consecutive $a,b$ with $ab=n!/4$ reconstruct
$x=2a+1$ satisfying (B). This is an equivalence, not just a filter.

For every odd prime $p\le n$, let $q_p=p^{v_p(n!)}$. Coprimality forces the
whole block $q_p$ into exactly one of $a,b$. Hence there is one sign
$\varepsilon_p\in\{\pm1\}$ for which
$$x\equiv\varepsilon_p\pmod{q_p},\qquad
 v_p(x-1)+v_p(x+1)=v_p(n!),\quad
 \min\{v_p(x-1),v_p(x+1)\}=0.\tag{P}$$
These signs are componentwise and need not agree for different $p$.

Consecutive integers also give
$$\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}.$$
There is therefore a **unique** $\delta\in\{\pm1\}$ such that
$$v_2(x-\delta)=s-1,\quad v_2(x+\delta)=1,\quad
 x=\delta+2^{s-1}u\quad(u\text{ odd}),$$
or $x\equiv\delta+2^{s-1}\pmod{2^s}$. [R1-partial; R2-selected;
Derivation from (N).] The sign $\delta$ is not automatically the sign
$\varepsilon$ selecting a bounded cofactor below.

### Exact all-subsets characterization

Let $O=n!/2^s=\prod_{j=1}^q p_j^{e_j}$ be the odd part. For every subset
$J\subseteq\{1,\dots,q\}$, put $S_J=\prod_{j\in J}p_j^{e_j}$ and $T_J=O/S_J$.
Then solutions for this fixed $n$ correspond **exactly** to subsets satisfying
$$A_J=2S_J,\qquad B_J=2^{s-1}T_J,\qquad |A_J-B_J|=2,\tag{M}$$
with $x=(A_J+B_J)/2$. [R2-a8; Derivation.]

Indeed, the odd part of the valuation-one factor determines $J$, proving
necessity. Conversely $A_JB_J=n!$ and $|A_J-B_J|=2$ imply
$((A_J+B_J)/2)^2-1=n!$. Thus the **all-subsets theorem is correct**. It does
not say every formal sign pattern satisfies the difference equation.

## 2. Fixed-cofactor bounds with their exact hypotheses

For $X=\prod p_i^{\alpha_i}>1$, write $K(X)=\max\alpha_i$ and
$\omega(X)$ for the number of distinct primes. Every branch condition below is
**existential in one sign** $\varepsilon\in\{\pm1\}$, with $k$ or $r$ fixed
before the unknown solution is considered.

The two divisor inputs are:

1. If $n\ge2$, $X>1$, and $X\mid n!$, then
   $$X\le n^{K(X)\pi(n)}\le e^{3nK(X)/2}.$$
   The last inequality uses the stated classical Chebyshev upper bound
   $\pi(t)\le3t/(2\log t)$ for $t\ge2$. [R2-selected; externally sourced
   elementary input, not formalized here.]
2. If $X>1$, $X\mid n!$, $\omega(X)\le r$ with fixed $r\ge1$, and $a>0$ is an
   integer, then Legendre's formula gives
   $$X\le n^{n/a}(ar+1)^{nr}.\tag{L}$$
   Its proof uses $\alpha_p\le v_p(n!)\le n/(p-1)$, splitting at $p\le ar+1$.
   [R2-a8; R2-selected; Derivation.]

Taking $X=x-\varepsilon$, which divides $n!$, and using
$$n!=x^2-1\le2(x-\varepsilon)^2\quad(x\ge3),\qquad(n/e)^n\le n!,$$
gives the following. The small cases $n=1,2,3$ (and $n=0$ if included) are
nonsquares, so an unbounded solution branch has $n\ge4$ and $x\ge5$.

| Existential branch on the same original $x$ | Proved bound for $n\ge4$ | Quantitative specialization |
|---|---|---|
| $K(x-\varepsilon)<k$, fixed integer $k\ge2$ | $n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}$ | $k=2$: $n\le64$ |
| same | same | $k=3$: $n<1305$, i.e. $n\le1304$ [Control] |
| same | same | $k=7$: $n<213000000<10^9$ [Control; deliberately coarse rational ceiling] |
| $\omega(x-\varepsilon)\le r$, fixed integer $r\ge1$, $a=4$ | $n\le2^{2/n}e^2(4r+1)^{4r}\le\sqrt2e^2(4r+1)^{4r}$ | $r=1$: $n\le6531$; $r=2$: $n<450000000$ [Control] |
| $\omega(x-\varepsilon)\le r$, fixed $r\ge1$, integer $a>2$ | $n\le2^{a/(n(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}$ | $a=2$ is forbidden |
| same, $a=8$ | $n\le2^{1/3}e^{4/3}(8r+1)^{8r/3}$ | $r=1$: exact rational certificate $n<1957.86801<2000$ |

For the maximum-exponent row, if $q=K(X)<k$ then $q\le k-1$, so
$(n/e)^n\le2e^{3nq}\le2e^{3n(k-1)}$; taking $n$th roots proves the bound.
For the few-prime rows, (L) yields
$$(n/e)^{n(1-2/a)}\le2(ar+1)^{2nr},$$
and taking the positive power $1/(n(1-2/a))$ proves the general formula.
[R2-a8; R2-selected; Derivation.] At $a=8,r=1$, the exact rational
certificate is
$$2^{1/3}e^{4/3}9^{8/3}
 <\frac{63}{50}\left(3\frac{29}{20}\right)
   \left(81\left(\frac{21}{10}\right)^2\right)
 =1957.86801<2000.$$
Thus **$a=8$ supplies the stronger preserved prime-power cutoff $n<2000$**;
the $a=4$ range $n\le6531$ remains a separate checked derivation and search
range. Neither inequality is uniform in a parameter allowed to grow with $n$.

### Filtered classifications actually obtained

* If some cofactor is squarefree ($K\le1$), the bound $n\le64$ together with
  [R2-selected]'s exact square search gives exactly $(4,5),(5,11),(7,71)$.
* If some cofactor is a prime power ($\omega\le1$), [R2-a8] gives $n<2000$ and
  its exact search through 1999 leaves only $(4,5)$. Independently in the
  preserved evidence, [R2-selected]'s $n\le6531$ and exact search through
  6531 give the same filtered classification.

The filters and their ranges must not be dropped. My control separately
checks all square roots for $1\le n\le64$ and all subsets for $4\le n\le16$
($202$ subset candidates); it does **not** reproduce the searches through
1999, 6531, or 29 and makes no larger-search claim. [R2-a8]'s accepted subset
machine has $2{,}890$ candidates through 29.

## 3. Same-witness valuation/sign cross-check

The exact computed table below uses $K_\pm=K(x\pm1)$ and
$\omega_\pm=\omega(x\pm1)$. The last columns list all signs $\varepsilon$
for which $x-\varepsilon$ is squarefree or a prime power.

| $n,x$ | $s$ | $(v_2(x-1),v_2(x+1))$ | $\delta$ | $(K_-,K_+)$ | $(\omega_-,\omega_+)$ | squarefree $\varepsilon$ | prime-power $\varepsilon$ |
|---|---:|---|---:|---|---|---|---|
| $(4,5)$ | 3 | $(2,1)$ | $+1$ | $(2,1)$ | $(1,2)$ | $-1$ | $+1$ |
| $(5,11)$ | 3 | $(1,2)$ | $-1$ | $(1,2)$ | $(2,2)$ | $+1$ | none |
| $(7,71)$ | 4 | $(1,3)$ | $-1$ | $(1,3)$ | $(3,2)$ | $+1$ | none |

This gives the required adversarial sign controls:

1. At $(5,11)$, $x-1=10$ is squarefree but $x+1=12=2^2\cdot3$ is not.
   Therefore “some sign” cannot be strengthened to “both signs.”
2. At $(4,5)$, $\omega(x-1)=1$ but $\omega(x+1)=2$, independently giving the
   same warning for prime powers.
3. On all three rows the squarefree sign is opposite to $\delta$, whereas the
   sole prime-power sign at $(4,5)$ agrees with $\delta$. Hence there is no
   justified identification of the bounded-cofactor sign with the high-2-adic
   sign. These are finite examples, not a general sign rule.

The results **do combine as a same-witness conjunction**: once an original
$(n,x)$ and one $\varepsilon$ satisfy a fixed branch, its Archimedean bound
holds simultaneously with (N), (P), and the unique $\delta$ presentation.
They do not combine into a coverage theorem, and no unrelated $x$ or
independently chosen prime witnesses are introduced.

## 4. Complement and other obstructions

### Complement does not switch a given solution's 2-adic presentation

At $(n,x)=(4,5)$, $s=3$ and $O=3$. The solution uses $S=3,T=1$:
$$A=2S=6,\qquad B=2^{s-1}T=4,\qquad |A-B|=2.$$
Its complementary subset has $S'=1,T'=3$, so
$$A'=2,\qquad B'=12,\qquad |A'-B'|=10.$$
It is not a solution and is not the pair $(4,6)$ with the original factors
swapped. [Control.] This refutes only the isolated sentence asserting that
complementation switches a given solution's 2-adic assignment. It **does not
refute (M)**: enumerating every subset still covers both valuations and every
actual allocation.

### Further adversarial boundaries

* At the genuine solution $(7,71)$, $15\mid O=315$ but
  $71\equiv11\pmod{15}$, neither $+1$ nor $-1\equiv14$. Componentwise signs
  modulo $3$ and $5$ do not become one uniform sign modulo an arbitrary
  composite divisor. [R1-partial; Control.]
* Dropping $X\mid n!$ from the first divisor lemma is invalid: $X=29,n=2$ has
  $K(X)=1$, but $29>e^3$ since $e^3<27$. Also $v_2(8)=3>4/2$ although
  $8\mid4!$, showing why (L) uses $n/(p-1)$, not $n/p$. [Control.]
* Equality $p=n$ is necessary: $5\mid(11-1)$ at $(5,11)$.
* The source's printed $4e^2 9^8<10^9$ is false:
  $$4e^2 9^8>25\,9^8=1076168025>10^9,$$
  using $e>1+1+1/2=5/2$. The repaired bounds above do not rely on that print
  comparison or on any fresh $10^9$ computation. [Control.]

## 5. First remaining obstruction: uniform coverage

No fixed $k$ or $r$ has been proved to cover every sufficiently large original
solution. A sufficient missing statement would be
$$\exists r\ \exists N_0\ \forall(n,x)\ \big[(B)\land n>N_0
 \implies\exists\varepsilon\in\{\pm1\}:\omega(x-\varepsilon)\le r\big],$$
with $r,N_0$ fixed independently of $(n,x)$, or the analogous statement for
$K(x-\varepsilon)<k$. Alternatively, supply another global Archimedean bound
for (N).

The valuation identities do not provide this. Every actual factor trivially
has some solution-dependent parameters, potentially as large as
$\omega(x-\varepsilon)\le\pi(n)$ or Legendre-dependent exponent caps.
Substituting those parameters into the formulas leaves an $n$-dependent
inequality. The subset machine has $2^{\pi(n)-1}$ sign patterns and its
congruence allocations need the exact difference/size condition. Known
solutions and bounded searches cannot establish an asymptotic coverage claim.
Thus the bounded results cannot be upgraded to global finiteness, let alone to
the unrestricted set equality.

## 6. Controls executed and checks not run

From this member directory I ran:

```text
python3 -m py_compile control.py   # exit 0
python3 control.py                # exit 0
```

`control.stdout` contains the full successful output, including
`ALL SCOPED CONTROLS PASS`; `control.stderr` and both byte-compile output files
are empty. Exact comparisons use `Fraction`; displayed decimals are diagnostic.
The Taylor upper bound for $e$ and rational bounds for $\sqrt2,2^{1/4}$ are
certified in the script. Failed attempts and diagnostics are retained:
`control-attempt{1,2,3}.{stdout,stderr}` and `commands-attempt{1,2,3}.txt`.
Attempts 1–2 used an over-tight coarse $k=7$ display ceiling; attempt 3 also
caught a reversed-test typo in the standalone $8\mid4!$ example. None is
counted as successful evidence.

Not run: a Lean/formalization check; a general formal proof of Chebyshev or
Stirling; any search beyond the ranges explicitly reported here; a new $10^9$
replay; or reruns of the prior authors' scripts. The accepted R1/R2 evidence
was read and hash-checked, not treated as my independent execution. There is
no admission, release, owner-acceptance, or native-assurance claim.
