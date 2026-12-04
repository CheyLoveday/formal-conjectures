# Route B: exact prime-log transport and a quantitative Matveev-budget obstruction

## 0. Exact outcome and scope

For every positive solution of $n!+1=x^2$ with $n\ge4$, put

$$N=n!/4,\qquad a=(x-1)/2,\qquad b=(x+1)/2.$$

Thus $b-a=1$, $ab=N$, and $\gcd(a,b)=1$. This note proves an exactly quantified necessary inequality for every such solution (Theorem 2 below; new to this campaign's artifacts, with no literature-novelty claim), derives the same condition from two other logarithmic representations, and proves that the standard explicit Matveev estimate cannot satisfy the resulting no-solution test for any sufficiently large $n$. The budget overshoot is quantified by (13), with an explicit elementary Chebyshev lower-bound proof.

This is **not** a solution of Brocard's problem, not uniform fixed-$k$/fixed-$r$ coverage, and not a global cutoff for $n$. It identifies the first missing global approximation statement within the prime-log method, namely (14). The original solution population and its single pair $(a,b)$ are retained throughout; no existential sign is strengthened and no complementary allocation is substituted for a solution.

Dependencies are:

* **[M]** the explicit rational Matveev estimate quoted in Section 2;
* **[E]** elementary prime factorization, Legendre valuations, $n!\le n^n$, and the self-contained binomial-coefficient argument in Lemma 3;
* **[C]** exact integer/rational controls and separately labelled high-precision diagnostics in `exact_control.py`;
* **[R3]** only the consecutive-coprime normalization and adverse-control motivation from the corrected Round 3 synthesis. No rejected R3 algebra is used. In particular, this note does not alter or reuse the fixed-$r$ rearrangement; its corrected factor $e^n$ is not dropped anywhere.

No ABC assumption, heuristic probability, fixed-$S$ conclusion with fixed $S$, or finite-search asymptotic is used.

## 1. Exact full-block logarithmic transport

For $n\ge4$, let $p_1,\dots,p_q$ be all primes at most $n$, so $q=\pi(n)$, and define

$$e_2=v_2(n!)-2,\qquad e_p=v_p(n!)\quad(p\ \text{odd}),\qquad B_n=\max_{p\le n}e_p.$$

Then $N=\prod_{p\le n}p^{e_p}$, every $e_p$ is positive, and $1\le B_n\le n$. The last inequality follows from $v_p(n!)\le n/(p-1)$.

**Proposition 1 (exact transport).** For every actual solution, there is a unique $\sigma=(\sigma_p)\in\{\pm1\}^q$ such that

$$R_\sigma:=\frac ab=\prod_{p\le n}p^{\sigma_p e_p},\qquad \left|R_\sigma-1\right|=\frac1b. \tag{1}$$

Conversely, if coprime positive consecutive integers $a<b$ satisfy $ab=N$, then $x=2a+1$ satisfies $n!+1=x^2$.

*Proof.* The cases $n=1,2,3$ are directly impossible. For $n\ge2$, $x$ is odd, and substitution of $x=2a+1$ gives $ab=N$ and $b-a=1$. Consecutive integers are coprime. Hence every complete prime-power block of $N$ lies wholly in exactly one of $a,b$. Choose $\sigma_p=1$ exactly when that block lies in $a$. Unique factorization gives the product in (1), uniqueness of the sign vector, and $R_\sigma\ne1$. Since $a<b$ and $b-a=1$, $|a/b-1|=1/b$. The converse is immediate. $\square$

This is a statement for all $2^q$ complementary unitary-divisor allocations, with the actual solution allocating each block on its original side. In particular, the coefficient bound $B_n$ is independent of the solution and of $\sigma$.

Also $b^2=b(b-1)+b=N+b>N$. Consequently, with

$$L_n:=\frac12\log N=\frac12\log(n!/4),$$

we have the strict Archimedean inequality

$$\log b>L_n,\qquad\text{hence}\qquad b^{-1}<e^{-L_n}. \tag{2}$$

## 2. Imported theorem, with all varying parameters visible

**[M] Matveev estimate, rational specialization.** If $u_1,\dots,u_m$ are nonzero rational numbers and $\beta_1,\dots,\beta_m$ are integers with $\prod_j u_j^{\beta_j}\ne1$, then

$$\left|\prod_{j=1}^m u_j^{\beta_j}-1\right|\ge(eB)^{-C'},\qquad B=\max_j|\beta_j|, \tag{3}$$

where $H(r/s)=\max(|r|,|s|)$ for a reduced rational $r/s$ and

$$C'=\frac e2\,m^{4.5}30^{m+3}\prod_{j=1}^m\max\{1,\log H(u_j)\}. \tag{4}$$

Source checked: Jan-Hendrik Evertse, *Linear Forms in Logarithms* (April 2011), Theorem 1.7, pp. 3–4, [author-hosted PDF](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-linforms.pdf), retained SHA-256 `817ac420b0e5147228640f9343c98d8296a1d14159cc513ef3954a6b1ca12000`. Primary provenance: E. M. Matveev, *An explicit lower bound for a homogeneous rational linear form in logarithms of algebraic numbers. II*, Izv. Math. 64 (2000), 1217–1269, DOI `10.1070/IM2000v064n06ABEH000314`; Russian original, Corollary 2.3, pp. 127–128, [full original PDF](https://m.mathnet.ru/php/getFT.phtml?jrnid=im&paperid=314&what=fullt&option_lang=rus), retained SHA-256 `ed606b6ccfe3601c44276456535a017b656f36c05d362a1dd7c1479b2ac2e0cb`.

The theorem is uniform in $m$, the rational bases, and $B$. Here all three vary with $n$; none is frozen. Equations (3)–(4) are imports, not results reproved here.

## 3. Three exact theorem budgets

### 3.1 Prime-expanded form: smallest coefficients, varying many heights

Apply (3)–(4) to the primes $u_p=p$ and coefficients $\sigma_pe_p$. Since $H(p)=p$, define

$$H_n:=\prod_{p\le n}\max\{1,\log p\},\qquad
C_n:=\frac e2\,q^{4.5}30^{q+3}H_n,\qquad
M_n:=C_n\log(eB_n). \tag{5}$$

All these quantities depend only on $n$, not on the unknown solution or sign vector. Matveev gives $b^{-1}\ge(eB_n)^{-C_n}$, hence $\log b\le M_n$. Combining this with (2) proves the following exact partial theorem.

**Theorem 2 (prime-log necessary condition).** Every positive solution with $n\ge4$ satisfies

$$L_n<M_n. \tag{6}$$

More generally, if a particular $n\ge4$ satisfies $M_n\le L_n$, then there is no positive solution $n!+1=x^2$ for that $n$. The same conclusion holds with $M_n$ replaced by $C_n\log(en)$, since $B_n\le n$. $\square$

This covers every solution at that $n$, not a bounded-$K$ or bounded-$\omega$ branch. Whether (6) ever excludes a large $n$ is a separate budget question settled negatively in Section 4.

### 3.2 Prime-block bases: coefficient $B=1$ does not remove the main cost

One can instead take $u_p=p^{e_p}$ and coefficients $\sigma_p=\pm1$. Then $B=1$, while $\log H(u_p)=e_p\log p$. Put

$$C_n^{\mathrm{bl}}:=\frac e2\,q^{4.5}30^{q+3}
\prod_{p\le n}\max\{1,e_p\log p\}. \tag{7}$$

The exact conclusions are

$$\log b\le C_n^{\mathrm{bl}},\qquad L_n<C_n^{\mathrm{bl}}, \tag{8}$$

and $C_n^{\mathrm{bl}}\le L_n$ would exclude solutions at this $n$.

Termwise, $\max\{1,e_p\log p\}\ge\max\{1,\log p\}$, so the block height product is at least $H_n$. On the other hand, the prime-expanded multiplier changes from $\log(eB_n)$ to $1$; since $B_n\le n$, its logarithm is only $O(\log\log n)$. Most importantly, (7) still contains both $30^{q+3}$ and a height product at least $H_n$. Thus changing to prime blocks does not address either main asymptotic cost.

### 3.3 The two-base form is solution-dependent and tautological here

Apply [M] directly to $a^1b^{-1}$. Now $m=2$, $B=1$, $H(a)=a$, and $H(b)=b$. With

$$c_2:=\frac e2\,2^{4.5}30^5,$$

Matveev yields only $\log b\le c_2\log a\log b$. Since $a\ge2$ and $c_2\log2>1$, this is equivalent to

$$1\le c_2\log a, \tag{9}$$

which is automatic. Besides being vacuous, this bound involves the unknown solution's height $\log a$. Grouping all prime blocks into $a,b$ therefore does not supply the missing uniform bound.

## 4. Quantitative no-go for the prime and block tests

The exact logarithm of (5) is

$$\log M_n=\log(e/2)+4.5\log q+(q+3)\log30+\log H_n
+\log\log(eB_n). \tag{10}$$

For $n\ge4$ every term on the right is nonnegative. Hence

$$\log M_n\ge(q+3)\log30. \tag{11}$$

The same lower bound holds for $\log C_n^{\mathrm{bl}}$ by (7). It remains to compare $q=\pi(n)$ with $n$ without importing a fixed-$S$ assertion.

**Lemma 3 (elementary Chebyshev budget).** For all sufficiently large integers $n$,

$$\pi(n)\ge\frac{n}{4\log n}. \tag{12}$$

*Proof.* For $m\ge1$, $M={2m\choose m}$ is the largest of the $2m+1$ binomial coefficients in $(1+1)^{2m}$, so $M\ge4^m/(2m+1)$. Legendre's formula also gives

$$v_p(M)=\sum_{i\ge1}\left(\lfloor2m/p^i\rfloor-2\lfloor m/p^i\rfloor\right),$$

whose summands are $0$ or $1$ and vanish once $p^i>2m$. Therefore $p^{v_p(M)}\le2m$, and $M\le(2m)^{\pi(2m)}$. Taking logarithms,

$$\pi(2m)\ge\frac{m\log4-\log(2m+1)}{\log(2m)}.$$

For even $n=2m$ the right side is asymptotic to $n\log2/\log n$; for odd $n\ge3$ use $\pi(n)=\pi(n-1)$. Since $\log2>1/4$, (12) follows for all sufficiently large $n$. $\square$

For all sufficiently large $n$, (11)–(12) and nonnegativity give

$$\log M_n\ge\frac{\log30}{4}\frac n{\log n}.$$

On the other side, $n!\le n^n$ gives $L_n\le(n\log n)/2$, so eventually

$$\log L_n\le\log n+\log\log n.$$

Consequently there is an absolute effective threshold beyond which

$$\log(M_n/L_n)\ge
\frac{\log30}{4}\frac n{\log n}-\log n-\log\log n. \tag{13}$$

The right side tends to $+\infty$. In particular,

$$M_n/L_n\longrightarrow+\infty,$$

so the no-solution test $M_n\le L_n$ from Theorem 2 fails for every sufficiently large $n$. The identical display with $C_n^{\mathrm{bl}}$ in place of $M_n$ follows from the same $30^{q+3}$ term, so the block test also fails eventually.

This is stronger than saying that constants are inconveniently large. On the logarithmic budget scale, the available exponent grows at least like $n/\log n$, whereas the required exponent has size whose logarithm is $O(\log n)$. The factor $30^{\pi(n)}$ alone forces the loss.

The height product is an independent obstruction, not merely an additional multiplier. Since $\log p>1$ for $p\ge3$, restricting its logarithm to $p>\sqrt n$ and using $\pi(\sqrt n)\le\sqrt n$ gives

$$\log H_n\ge(\pi(n)-\pi(\sqrt n))\log\log\sqrt n
\ge(\pi(n)-\sqrt n)\log\log\sqrt n.$$

Lemma 3 therefore yields $\log H_n=\Omega(n\log\log n/\log n)$. The same lower bound holds for the block height product. Consequently, deleting only $H_n$ would leave the exponential-in-$q$ loss, while deleting only $30^{\pi(n)}$ would still leave a budget overshoot tending to infinity. Both costs must be addressed by any rescue of this Matveev-shaped route.

## 5. First missing global statement

For $n\ge4$ and $\sigma\in\{\pm1\}^{q_n}$, let $R_{n,\sigma}=\prod_{p\le n}p^{\sigma_pe_p}$ as in (1). A sufficient global input for the prime-log route is:

$$\boxed{\begin{gathered}
\exists N_0\ \forall n>N_0\ \exists D_n\le L_n\ \forall\sigma\in\{\pm1\}^{q_n},\\
\left|R_{n,\sigma}-1\right|\ge e^{-D_n}.
\end{gathered}} \tag{14}$$

Here $D_n$ may depend on $n$, but not on a solution or on $\sigma$. Unique factorization makes $R_{n,\sigma}\ne1$, so no nonzero-form exception is hidden.

**Why (14) would cover all original solutions.** An actual solution supplies one $\sigma$ and (1)–(2). If (14) held, then

$$e^{-L_n}>b^{-1}=\left|R_{n,\sigma}-1\right|\ge e^{-D_n}\ge e^{-L_n},$$

a contradiction. Thus no original solution with $n>N_0$ would remain. This statement is stronger than the Brocard conclusion, but it is exactly the uniform approximation input that the all-prime logarithmic approach could transport back without changing population or sign.

Matveev supplies the approximation bound for every $n$ and every $\sigma$, with the solution-independent value $D_n=M_n$ (or $C_n^{\mathrm{bl}}$ in the block representation), but (13) proves that the crucial size condition $D_n\le L_n$ fails eventually. The first residual obligation is therefore not another fixed-branch cutoff: it is a new global approximation estimate satisfying (14), or a genuinely different mechanism exploiting the special Legendre coefficients beyond what [M] sees.

## 6. Controls actually executed

Run in this directory with Python 3.12.14:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 exact_control.py \
  > exact-control.stdout 2> exact-control.stderr
```

Final exit status was `0`; standard error was empty. All integer and `Fraction` assertions are exact.

* The known controls passed with
  $(a,b,R,|R-1|)=(2,3,2/3,1/3)$ at $n=4$,
  $(5,6,5/6,1/6)$ at $n=5$, and
  $(35,36,35/36,1/36)$ at $n=7$. Their respective $B_n$ are $1,1,2$.
* Every full-block allocation for $4\le n\le24$ was enumerated exactly: $2,708$ allocations, with ordered consecutive pairs only at $(n,x)=(4,5),(5,11),(7,71)$. This is only a regression test of Proposition 1, not an asymptotic claim.
* The central-binomial inequalities used in Lemma 3 were checked exactly for every $1\le m\le200$, including $p^{v_p(M)}\le2m$ for every $p\le2m$. This finite control does not replace the asymptotic proof.
* Adverse allocation $(a,b)=(1,6)$ has $ab=4!/4$ and $\gcd(a,b)=1$, but $b-a=5$. It is an arithmetic countermodel to dropping consecutiveness, not a Diophantine counterexample.
* At $n=6,x=11$, the relaxed odd-prime congruences $x^2\equiv1\pmod p$ and $\gcd(x-1,x+1)=2$ hold, but $x^2-1=120\ne720$ and a full prime-block condition fails.
* At $(7,71)$, $15\mid315=7!/16$ but $71\bmod15=11$, so componentwise signs do not upgrade to one sign at that composite modulus.

The script also evaluated (5) at $n=4,5,7,10,100,1000,10000$ using `mpmath` at 80 decimal digits. These displays are diagnostics only and no proof or cutoff depends on rounding:

| $n$ | $q$ | $B_n$ | $\log L_n$ | $\log M_n$ | $\log M_n-\log L_n$ |
|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 1 | -0.109949099777 | 20.5260498679 | 20.6359989677 |
| 5 | 3 | 1 | 0.530980360142 | 26.2277252314 | 25.6967448712 |
| 7 | 4 | 2 | 1.27240689972 | 32.1158107838 | 30.8434038841 |
| 100 | 25 | 95 | 5.19947191832 | 140.295832196 | 135.096360278 |
| 1000 | 168 | 992 | 7.99137945227 | 893.441368271 | 885.449988819 |
| 10000 | 1229 | 9993 | 10.6226379687 | 6769.78381889 | 6759.16118092 |

An initial script run exited `1` because a product assertion accidentally used Python `^` (XOR) instead of `**`. Its stdout/stderr are retained as `control-fail-01.*`; the assertion was corrected and the entire script rerun successfully. No failed numerical output is used as evidence.

`source_check.sh` also exited `0` with empty standard error. Its retained output verifies the Evertse, Matveev-original, and R3 source hashes and extracts Theorem 1.7 and primary Corollary 2.3. Final artifact hashes are listed in `SHA256SUMS.txt`.

No Lean file was authored or compiled. No external factorial-square search was replayed. The asymptotic conclusion rests on the displayed proof and [M], not on the diagnostic table. Brocard's problem and uniform cofactor coverage remain open.
