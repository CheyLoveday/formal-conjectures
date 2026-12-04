# Erdős 398: a checked valuation/cofactor bound and its exact limitation

## 0. Scope and source

I use positive integers $n,x$ and consider
$$n!+1=x^2.\tag{B}$$
Replacing $x$ by $-x$ handles all integer $x$.

Primary source: Abderrahim Makki Naciri, “On the Brocard–Ramanujan equation with 7-free integers and prime powers,” *Integers* **25** (2025), #A71, especially Lemmas 1–2 (pp. 3–4) and Theorem 1 (pp. 4–5). Local file: `results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf`, SHA-256 `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`.

For $X=\prod_{i=1}^r p_i^{\alpha_i}>1$, put $\omega(X)=r$ and $K(X)=\max_i\alpha_i$. “$k$-free” means $K(X)<k$; “squarefree” means $K(X)\le1$; “prime power” means $\omega(X)=1$. The phrase “some sign” below means **there exists** $\varepsilon\in\{1,-1\}$ satisfying the stated condition on $x-\varepsilon$. This existential quantifier is essential.

**Outcome.** I reprove the two finite bounds, sharpen the few-prime-factor bound before Naciri’s final overestimate, and obtain the explicit cutoffs
$$\begin{array}{c|c|c}
\text{cofactor condition, for some sign}&\text{proved range}&\text{exact filtered search result}\\
\hline
K(x-\varepsilon)\le1&n\le64&(4,5),(5,11),(7,71)\\
\omega(x-\varepsilon)\le1&n\le6531&(4,5)\\
K(x-\varepsilon)<k\ (k\ge2\text{ fixed})&n\le2^{1/4}e^{3k-2}&\text{finitely many}\\
\omega(x-\varepsilon)\le r\ (r\ge1\text{ fixed})&n\le\sqrt2\,e^2(4r+1)^{4r}&\text{finitely many}
\end{array}$$
The second row is independently exhausted here. The 7-free range is also bounded by $2^{1/4}e^{19}=212252422.207\ldots<10^9$, but I did **not** exhaust that range and do not claim the old $10^9$ computation as new work. Nothing here settles unrestricted (B).

## 1. The two divisor lemmas, with their actual hypotheses

All that is needed for these lemmas is divisibility; (B) is not used.

### Lemma A (maximum-exponent divisor bound)

If $n\ge2$, $X>1$, and $X\mid n!$, then every prime divisor of $X$ is at most $n$, and
$$X\le n^{K(X)\pi(n)}\le \exp\!\left(\frac{3nK(X)}2\right).$$
The last step uses the stated Chebyshev upper bound $\pi(n)\le 3n/(2\log n)$ ($n\ge2$), exactly as in Naciri’s Lemma 1.

*Proof.* Write $X=\prod_{i\in I}p_i^{\alpha_i}$. Divisibility gives $p_i\le n$, $\alpha_i\le K(X)$, and $|I|\le\pi(n)$. Hence $X\le n^{K(X)|I|}$. Taking logarithms and applying Chebyshev finishes the proof. $\square$

### Lemma B (few-distinct-prime divisor bound)

If $X>1$, $X\mid n!$, $\omega(X)=r\ge1$, and $a$ is a positive integer, then
$$X\le n^{n/a}(ar+1)^{nr}.\tag{1}$$
This is Naciri’s Lemma 2, written with $r$ rather than immediately enlarged to a parameter $l$.

*Proof.* Legendre’s formula gives, for each $p_i\mid X$,
$$\alpha_i\le v_{p_i}(n!)=\sum_{j\ge1}\left\lfloor n/p_i^j\right\rfloor
 \le\sum_{j\ge1}n/p_i^j=\frac n{p_i-1}.\tag{2}$$
Split $I$ into $J=\{i:p_i\le ar+1\}$ and its complement. On $J$, (2) gives $\alpha_i\le n$, so $\sum_{i\in J}\alpha_i\le nr$. Thus
$$\prod_{i\in J}p_i^{\alpha_i}\le(ar+1)^{nr}.$$
Off $J$, $p_i-1>ar$, so each $\alpha_i<n/(ar)$ and $\sum_{i\notin J}\alpha_i<n/a$. Since $p_i\le n$,
$$\prod_{i\notin J}p_i^{\alpha_i}\le n^{n/a}.$$
Multiplication gives (1). $\square$

The proof uses $\alpha_i\le n/(p_i-1)$, **not** $\alpha_i\le n/p_i$. Divisibility is also indispensable; see the adverse controls below.

## 2. From a restricted cofactor to a finite range

If (B) holds and $x-\varepsilon$ is the selected cofactor, then
$$n!=(x-\varepsilon)(x+\varepsilon),\qquad x-\varepsilon\mid n!.\tag{3}$$
For $x\ge3$,
$$(x-\varepsilon)(x+\varepsilon)=x^2-1\le2(x-\varepsilon)^2.\tag{4}$$
For example, at $\varepsilon=1$ the difference of the two sides is $(x-1)(x-3)$; at $\varepsilon=-1$ it is $(x+1)(x+3)$. Also $n=1,2,3$ give $n!+1=2,3,7$, none a square. For a solution with $n\ge4$ I have $x\ge5$, so (4) and $2^{1/n}\le2^{1/4}$ apply.

### Theorem A (fixed $k$-free cofactor)

Fix $k\ge2$. If a solution of (B) has $K(x-\varepsilon)<k$ for some sign, then $n$ lies in a fixed finite range. More precisely, for $n\ge4$,
$$n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}.\tag{5}$$

*Proof.* Put $q=K(x-\varepsilon)\le k-1$. Lemma A and (3) give $x-\varepsilon\le e^{3nq/2}$. By (4) and $(n/e)^n\le n!$,
$$\left(\frac ne\right)^n\le n!\le2e^{3nq}\le2e^{3n(k-1)}.$$
Taking the $n$th root and multiplying by $e$ proves (5). $\square$

For $k=2$, (5) and $n\ge4$ give
$$n\le2^{1/4}e^4=64.9285084854\ldots<65,$$
so $n\le64$. For $k=7$, they give $2^{1/4}e^{19}=212252422.207\ldots<10^9$. Finiteness is a statement for each **fixed** $k$, not a uniform bound valid when $k$ grows with $n$.

### Theorem B (at most $r$ distinct primes)

Fix $r\ge1$. If a solution has $\omega(x-\varepsilon)\le r$ for some sign, then, for $n\ge4$,
$$n\le2^{2/n}e^2(4r+1)^{4r}\le\sqrt2\,e^2(4r+1)^{4r}.\tag{6}$$

*Proof.* Lemma B with $a=4$, followed by monotonicity in $\omega(x-\varepsilon)\le r$, gives
$$x-\varepsilon\le n^{n/4}(4r+1)^{nr}.$$
Using (3), (4), and Stirling’s lower inequality,
$$\left(\frac ne\right)^n\le n!\le2n^{n/2}(4r+1)^{2nr}.$$
Take the $n$th root, divide by $\sqrt n$, and square:
$$n\le2^{2/n}e^2(4r+1)^{4r}.$$
Finally $n\ge4$ gives $2^{2/n}\le\sqrt2$. $\square$

For a prime-power cofactor, $r=1$ and (6) become
$$n\le2^{2/n}e^2 5^4\le\sqrt2\,e^2 5^4
 =6531.0645926520\ldots<6532.\tag{7}$$
Thus an integer solution in this branch has $n\le6531$. This sharper cutoff comes from retaining $(4r+1)^{nr}$ in Lemma B instead of replacing it by Naciri’s much larger $(4l+1)^{nl}$ with $r<l$.

## 3. Exact bounded computation

`verify.py` was byte-compiled and run with Python 3.12.14. It checks every $n=1,\ldots,6531$, updates $n!$ exactly, computes $m=\operatorname{isqrt}(n!+1)$, and accepts a square only after checking $m^2=n!+1$. There are no floating-point tests in the search or factorization. Its complete output is in `verification-output.json`.

The exact square hits are precisely
$$(n,m)=(4,5),(5,11),(7,71).$$
Their cofactor data are
$$\begin{array}{c|c|c|c|c}
n&m-1&(K,\omega)&m+1&(K,\omega)\\\hline
4&2^2&(2,1)&2\cdot3&(1,2)\\
5&2\cdot5&(1,2)&2^2\cdot3&(2,2)\\
7&2\cdot5\cdot7&(1,3)&2^3\cdot3^2&(3,2)
\end{array}$$
Consequently:

* within the **proved squarefree range** $n\le64$, all three hits have a squarefree cofactor for some sign;
* within the **proved prime-power range** $n\le6531$, only $(4,5)$ has a prime-power cofactor for some sign.

Combining these exhaustive checks with Theorems A and B proves the two filtered classifications stated in Section 0. The larger search to 6531 is only a convenient common covering range; it is not a new computational record and has no unrestricted extension beyond that range.

The script also derives rational upper and lower bounds for $e$ from 25 Taylor summands and an explicit geometric tail estimate. It verifies rational upper bounds for $\sqrt2$ and $2^{1/4}$ by squaring/taking fourth powers, and uses these exact inequalities to certify $n<65$, $n<6532$, and the displayed $10^9$ comparisons. Decimal values are diagnostic displays, not the basis of an integer cutoff.

## 4. An independent exact valuation/coprime invariant

For $n\ge4$, set $A=n!/4$. Then (B) has a completely equivalent consecutive-coprime form:
$$a=\frac{x-1}{2},\qquad b=\frac{x+1}{2},\qquad b-a=1,\qquad ab=A,\qquad \gcd(a,b)=1.\tag{8}$$
Indeed $x$ is odd because $n!+1$ is odd. Consecutive integers are coprime, and $4ab=x^2-1=n!$. Conversely, positive consecutive $a,b$ with $ab=A$ give $x=2a+1$ satisfying (B). In particular, $a,b$ are consecutive $n$-smooth integers; every prime divisor is at most $n$.

This normalization gives a valuation allocation, not merely a heuristic. Let $s=v_2(n!)$.

* For every odd prime $p$, $v_p(a)+v_p(b)=v_p(n!)$ and coprimality forces one valuation to be zero. Equivalently,
  $$v_p(x-1)+v_p(x+1)=v_p(n!),\qquad \min\{v_p(x-1),v_p(x+1)\}=0.$$
* Since $v_2(ab)=s-2$, one of $a,b$ contains all the remaining factors of 2. Returning to $x\pm1$ gives
  $$\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}.\tag{9}$$
  Thus, for a unique $\delta\in\{\pm1\}$, $v_2(x-\delta)=s-1$ and $v_2(x+\delta)=1$. Equivalently,
  $$x=\delta+2^{s-1}u\quad(u\text{ odd}),\qquad
  x\equiv\delta+2^{s-1}\pmod{2^s}.\tag{10}$$

For the three searched solutions, `(8)`–`(10)` were checked directly. The certificates are
$$\begin{array}{c|c|c|c|c|c}
n&x&(a,b)&s&v_2(x-1),v_2(x+1)&x\bmod2^s\\\hline
4&5&(2,3)&3&2,1&5\\
5&11&(5,6)&3&1,2&3\\
7&71&(35,36)&4&1,3&7.
\end{array}$$
The script additionally checks the complete odd-prime valuation split for every prime $p\le n$ on these witnesses. This is a genuine exact filter/invariant for a general search: at each odd prime an entire Legendre exponent goes to just one side, while (10) determines the two-adic residue. It does **not** supply an Archimedean upper bound on $n$.

## 5. Adverse and endpoint controls

The following wrong shortcuts are explicitly rejected and tested in `verify.py`.

1. **Dropping $X\mid n!$ from Lemma A.** Take $n=2$, $X=29$, so $K(X)=1$. Lemma A would assert $29\le e^{3nK/2}=e^3$, but $e^3<27<29$. Also $29\nmid2!$. The lemma is true only with its divisibility hypothesis.
2. **Replacing $n/(p-1)$ by $n/p$ in (2).** Here $8\mid4!$ and $v_2(8)=3>4/2$, while the correct bound $4/(2-1)=4$ holds.
3. **Changing $p\le n$ to $p<n$.** At the actual solution $(5,11)$, $5\mid(11-1)$. Equality $p=n$ must be retained.
4. **Forgetting the common factor 2.** At $(4,5)$, $\gcd(x-1,x+1)=\gcd(4,6)=2$. It is the halved consecutive pair $(2,3)$ that is coprime.
5. **Splitting the 2-adic valuation equally.** At $(7,71)$, $v_2(7!)=4$ but the two valuations are $1,3$, not $2,2$; (9) is the correct statement.
6. **Turning “some sign” into “both signs.”** At $(5,11)$, $x-1=10$ is squarefree but $x+1=12=2^2\cdot3$ is not. The existential theorem applies; the universal strengthening is false on this witness.
7. **Naciri’s printed prime-power numerical comparison.** The paper writes $4e^2 9^8<10^9$. In fact
   $$4e^2 9^8=1272298545.376\ldots>10^9.$$
   This is repaired already by using $n\ge4$ in its displayed derivation, which supplies $\sqrt2e^2 9^8<10^9$; the independent sharper estimate (7) gives the much smaller range 6531. The old large search is not needed for my prime-power classification.
8. **The 7-free parameter label.** With Naciri’s definition $K<k$, 7-free means $K\le6$. Substituting $k=7$ into the looser intermediate bound $2e^{3k+1}$ gives $2e^{22}$, which is not below $10^9$. The paper’s displayed $2e^{19}$ is valid when the integer cap $K\le6$ is used directly. My (5) makes that hypothesis explicit and gives the still smaller $2^{1/4}e^{19}$.

## 6. Why this does not prove Brocard directly

The finite statements require a **single fixed** $k$ or $r$ independent of the unknown solution. No result proved here shows that every sufficiently large solution has such a cofactor. A hypothetical solution can have squared factors on both sides (outside the squarefree branch), or at least two distinct primes on both sides (outside the prime-power branch). More generally, choosing $k$ or $r$ after seeing $n$ is not covered.

The trivial divisor information itself grows with $n$: for example $\omega(x-\varepsilon)\le\pi(n)$ and the available exponent caps depend on Legendre valuations. Substituting such $n$-dependent parameters into (5) or (6) leaves an $n$-dependent inequality, not a constant finite range. The consecutive-smooth formulation (8) is an if-and-only-if reformulation: one would still need a uniform size/count theorem for consecutive $n$-smooth $a,b$ satisfying $ab=n!/4$. Local valuation allocations can be compatible by congruences without producing an integer of the required size $\sqrt{n!+1}$.

**Exact residual obligation:** prove a fixed-parameter cofactor cover for all large solutions, or supply a new global/Archimedean bound for the consecutive-coprime machine. Neither follows from valuation identities alone.

Naciri also quotes Berndt–Galway computations through $n=10^9$ for the 7-free and looser prime-power classifications. I have treated that only as an imported source assertion, have not replayed it, and do not use it for either exhaustive classification above. The unrestricted Brocard–Ramanujan conjecture remains open.

## 7. Reproduction

From this member directory:

```bash
PYTHONPYCACHEPREFIX=.scratch/pycache python3 -m py_compile verify.py
python3 verify.py > verification-output.json
```

Both commands completed successfully. The JSON records the exact domain, all square hits, factor/valuation certificates, decimal diagnostics, and every adverse control. `SHA256SUMS` records final artifact hashes and the retained source-PDF hash.
