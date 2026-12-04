# Erdős 398, Round 4, Route C: Wilson-gap sieve and an exact fixed-window no-go

**Member:** m3, direction d4. **Status:** no fixed-$k$/fixed-$r$ coverage theorem and no new Archimedean bound is claimed. Brocard's problem remains open. The return is (i) an exact modular criterion recovered with a prior-art warning, (ii) explicit infinite exclusions, and (iii) a new scoped, quantitatively stated obstruction to every fixed Wilson-gap budget, including infinite nonsquare countermodels and an explicit machine-checked instance.

## 1. Quantifiers and notation

Throughout $n,x$ are positive integers and

$$N_n=n!+1.$$

For an odd prime $p$ and $p\nmid a$, write $\chi_p(a)=(a/p)\in\{\pm1\}$ for the Legendre symbol. For $d\ge1$, define

$$F_d=(d-1)!,\qquad A_d=F_d+(-1)^d,\qquad C_d=F_dA_d.$$

A *Wilson-gap witness* at $n$ is an integer $d\ge1$ such that $p=n+d$ is an odd prime and one of the following holds:

* **nonresidue:** $p\nmid A_d$ and $\chi_p(C_d)=-1$;
* **degenerate:** $p\mid A_d$ and $p^2\nmid N_n$.

Theorem 1 below shows that either kind proves $N_n$ is not a square. Let $T(n)$ be the least Wilson-gap witness, with $T(n)=\infty$ if there is none. No parameter is chosen from an unknown solution or from either cofactor $x\pm1$. In particular, the existential sign in the campaign target is neither used nor strengthened.

## 2. Exact Wilson-gap identity

**Theorem 1 (elementary, modulo Wilson's theorem).** Let $p=n+d$ be an odd prime. Then

$$F_d n!\equiv(-1)^d\pmod p,\qquad F_dN_n\equiv A_d\pmod p. \tag{1}$$

If $p\nmid A_d$, then $p\nmid N_n$ and

$$C_d\equiv F_d^2N_n\pmod p,\qquad \chi_p(C_d)=\chi_p(N_n). \tag{2}$$

Consequently a nonresidue Wilson-gap witness proves $N_n$ is nonsquare. If $p\mid A_d$, then $p\mid N_n$; if additionally $N_n=x^2$, then $p\mid x$ and $p^2\mid N_n$. Thus a degenerate witness also proves $N_n$ is nonsquare.

**Proof.** Wilson's theorem says $(p-1)!\equiv-1\pmod p$ for every prime $p$; pairing each residue with its inverse proves this in one line. Here

$$(p-1)!=n!\prod_{j=1}^{d-1}(n+j)
\equiv n!(-1)^{d-1}F_d\pmod p.$$

Multiplying by $(-1)^{d-1}$ gives the first congruence in (1), and adding $F_d$ gives the second. Also $p=n+d>d-1$, so $p\nmid F_d$. If $p\nmid A_d$, the second congruence forces $p\nmid N_n$, and multiplying it by $F_d$ gives (2). Finally, if $p\mid A_d$, then $p\mid F_dN_n$, hence $p\mid N_n$. If $N_n=x^2$, primality gives $p\mid x$, hence $p^2\mid N_n$. $\square$

Thus different $d$ do **not** provide independent probabilistic tests: by (2), each nondegenerate test computes the Legendre character of the same integer $N_n$ at a different prime.

**Corollary 1.1 ($d=1$).** If $n+1=p$ is prime and $N_n=x^2$, then $p^2\mid(p-1)!+1$; that is, $p$ is a Wilson prime.

Indeed $F_1=1$ and $A_1=0$. The condition is necessary, not sufficient: $13$ is a Wilson prime, but $12!+1=479001601$ is not square; the exact check in §7 gives $21886^2<N_{12}<21887^2$.

**Corollary 1.2 ($d=2,3$).** For $d\in\{2,3\}$, $C_d=2$. Hence if $p=n+d$ is prime and $p\equiv3$ or $5\pmod8$, then $N_n$ is nonsquare.

For $d=2$, $F_2=1,A_2=2$. For $d=3$, $F_3=2,A_3=1$. Neither is the degenerate case, and $(2/p)=(-1)^{(p^2-1)/8}$.

### Infinite exclusions without Dirichlet's theorem

For every prime $p\equiv3$ or $5\pmod8$ and each $d\in\{2,3\}$ for which $n=p-d\ge1$, $N_n$ is nonsquare. Both prime classes are infinite, by the following elementary Euclidean argument.

Suppose finitely many primes $p\equiv3\pmod8$ are known and let $P$ be their product (or $P=1$ initially). Put $M=2P^2+1$. Every odd prime $q\mid M$ satisfies $(2P)^2\equiv-2\pmod q$, so $q\equiv1$ or $3\pmod8$. But $M\equiv3\pmod8$, so some such $q$ is $3\pmod8$ (with odd exponent). It is not one of the primes dividing $P$, for $q\mid P$ would imply $q\mid1$. Iteration proves infinitude.

Similarly, for the class $5\pmod8$, put $M=4P^2+1$. Every $q\mid M$ has $(2P)^2\equiv-1\pmod q$, hence $q\equiv1$ or $5\pmod8$. Since $M\equiv5\pmod8$, some new $q$ is $5\pmod8$. This proves that Corollary 1.2 excludes infinitely many positive integers $n$, but says nothing about cofactors at the remaining $n$.

## 3. Fixed prime windows cannot cover all large $n$

For $D\ge1$, define the named availability assertion

$$\mathsf{Avail}(D,N_0):\qquad \forall n\ge N_0\ \exists d\in\{1,\dots,D\}\quad(n+d\text{ is prime}).$$

**Theorem 2 (elementary countermodels).** For every $D,N_0$, $\mathsf{Avail}(D,N_0)$ is false. Indeed, for every sufficiently large integer $q$, take

$$n=q(D+1)!+1\ge N_0.$$

Then, for every $1\le d\le D$,

$$n+d=(d+1)\left(q\frac{(D+1)!}{d+1}+1\right),$$

and both displayed factors exceed $1$. Hence every integer among $n+1,\dots,n+D$ is composite. $\square$

There is also the exact counting bound

$$\#\{1\le n\le X:\exists d\le D,\ n+d\text{ prime}\}\le D\pi(X+D),$$

because the left side is at most the number of pairs $(n,d)$ with $n+d\le X+D$ prime. The finite search below therefore cannot be upgraded to coverage merely by choosing $D=200$ or any other fixed $D$.

## 4. Strong no-go: infinitely many nonsquare bounded-window countermodels

Theorem 2 alone concerns prime availability. The following stronger result supplies actual nonsquare $N_n$ in its hypotheses. Its only non-elementary import is **Dirichlet's theorem**: if $\gcd(a,m)=1$, the progression $a,a+m,a+2m,\dots$ contains infinitely many primes. This exact statement is Theorem 4.2 in Kiran Kedlaya, *Notes on analytic number theory*, [Primes in arithmetic progressions](https://kskedlaya.org/ant/chap-primes-in-ap.html#T-dirichlet1). The coprimality hypothesis will be checked explicitly. No density or quantitative error-term form is used.

First isolate the standard reciprocity calculation.

**Lemma 3 (nonresidue class).** If $C>0$ is not a square, there are a modulus $Q$ and $\gcd(b,Q)=1$ such that every prime $p\equiv b\pmod Q$ has $\chi_p(C)=-1$.

**Proof.** Write $C=2^uM$ with $M$ odd.

If $M$ is a square, then $u$ is odd. Take $Q=8M$ and $b\equiv3\pmod8$, $b\equiv1\pmod M$. For $p$ in this class, $(2/p)=-1$ and $(M/p)=1$, so $(C/p)=-1$.

If $M$ is nonsquare, choose an odd prime $\ell\mid M$ of odd exponent. Let $Q=8\prod_{r\mid M,\ r\text{ prime}}r$. Require $p\equiv1\pmod8$; for every odd prime $r\mid M$ except $\ell$, require $p\equiv1\pmod r$; and choose $p\bmod\ell$ to be a quadratic nonresidue. These are coprime residue conditions. Since $p\equiv1\pmod4$, quadratic reciprocity gives $(r/p)=(p/r)$ for each odd $r\mid M$. Multiplicativity in the numerator now yields $(C/p)=-1$. $\square$

The imported quadratic-reciprocity formula is

$$(\ell/p)(p/\ell)=(-1)^{\frac{\ell-1}{2}\frac{p-1}{2}}$$

for distinct odd primes $\ell,p$, together with $(2/p)=(-1)^{(p^2-1)/8}$. A statement and proof are in Ben Lynn's Stanford notes, [Quadratic Reciprocity](https://crypto.stanford.edu/pbc/notes/numbertheory/quadrecip.html).

**Theorem 4 (fixed-$D$ no-go, using Dirichlet and reciprocity).** For every integer $D\ge1$, there are infinitely many positive integers $n$ such that $N_n$ is nonsquare and

$$D<T(n)\le 2^t+1, \qquad\text{where }t\text{ is minimal with }2^t>D. \tag{3}$$

In particular $T$ is not bounded by any constant on nonsquare cases. For every $D,N_0$, the assertion

$$\mathsf{Sieve}(D,N_0):\quad
\forall n\ge N_0\ [N_n\text{ nonsquare}\Longrightarrow T(n)\le D]$$

is false, with infinitely many countermodels above $N_0$.

**Proof.** Fix $D$ and put $e=2^t+1$. Then $e-1=2^t$, $F_e=(2^t)!$, and $A_e=F_e-1$ because $e$ is odd. Since $\gcd(F_e,A_e)=1$,

$$v_2(C_e)=v_2(F_e)+v_2(F_e-1)=2^t-1+0,$$

which is odd. Thus $C_e$ is nonsquare. Apply Lemma 3 to obtain $Q,b$ with $(C_e/p)=-1$ whenever $p\equiv b\pmod Q$.

For each $j=e-D,\dots,e-1$, choose a distinct prime $r_j>j$ not dividing $Q$, and impose $p\equiv j\pmod{r_j}$. These moduli are pairwise coprime to one another and to $Q$. Also $\gcd(j,r_j)=1$ because $0<j<r_j$. Combining these conditions with $p\equiv b\pmod Q$ by CRT therefore gives an eligible progression: its initial residue and its modulus $Q\prod_jr_j$ are coprime. Dirichlet's theorem gives infinitely many primes $p$ in it.

For any sufficiently large such $p$, put $n=p-e>0$. Theorem 1 at the prime $p=n+e$ gives

$$C_e\equiv F_e^2N_n\pmod p.$$

Since $(C_e/p)=-1$, $p\nmid C_e$ and $N_n$ is nonsquare. Moreover, for $1\le d\le D$, set $j=e-d$. Then

$$n+d=p-e+d=p-j,$$

which is divisible by $r_j$ and, for $p>j+r_j$, strictly exceeds $r_j$. Hence $n+d$ is composite. Therefore no shift $d\le D$ can be a Wilson-gap witness, whereas $e$ is a nonresidue witness. This proves $D<T(n)\le e$. Infinitely many sufficiently large $p$ give infinitely many distinct $n$, proving (3) and the failure of $\mathsf{Sieve}(D,N_0)$. $\square$

This does **not** show that any particular explicit family $n=q(D+1)!+1$ consists of nonsquares. The Dirichlet construction is what supplies the nonsquare conclusion.

## 5. Quantitative control and first missing global statement

An independent exact implementation tested $1\le n\le10000$ and $1\le d\le200$, finding that every $n$ except $4,5,7$ has a witness. Its results are:

* $9997$ rejected integers: $8767$ by a nonresidue and $1230$ by a degenerate test;
* exactly the survivors $4,5,7$, with exact roots $5,11,71$;
* the largest least witness among rejected integers is $T(7372)=135$, with $p=7507$;
* selected least witnesses are $T(12)=17$ ($p=29$), $T(562)=7$ ($p=569$), and $T(721)=12$ ($p=733$).

These are finite observations only. Theorem 4 proves that no fixed $D$ can bound $T(n)$ on all nonsquare $n$. The first missing global statement for this route is therefore **not** a larger fixed budget: it is a solution-independent global theorem controlling the location of nonresidue primes for $N_n$, with enough coverage to decide every $n\ge8$ (or a different global size argument replacing that control). Merely assuming such a nonresidue exists would be assuming the nonsquare conclusion at that $n$.

No statement here bounds $K(x-\varepsilon)$ or $\omega(x-\varepsilon)$, even conditionally on passing finitely many tests. Congruence compatibility alone is insufficient: at $n=4$, $x=7$ has $24\mid x^2-1$, but $x^2=49\ne25=4!+1$. This is an arithmetic/product counterexample, not a Diophantine counterexample.

## 6. Dependencies, prior art, and scope

* **E1:** Wilson's theorem and elementary modular arithmetic, with Wilson's theorem proved as indicated. Used in Theorem 1 and all its corollaries.
* **Q1:** Quadratic reciprocity and its supplement at $2$, with exact odd-prime hypotheses and the source linked above. Used for infinite exclusions and Lemma 3/Theorem 4.
* **D1:** Dirichlet's theorem on eligible arithmetic progressions, with the coprimality check in the proof of Theorem 4 and the source linked above. Used **only** for the stronger infinite no-go, not for the exact finite computation or Theorem 2.
* **C1:** `modular_controls.py` and retained stdout/stderr/exit status. Exact finite evidence only.

No ABC assumption, heuristic independence, fixed-$S$ theorem, prime-gap theorem, Baker bound, or R3 analytic cutoff is used. No R3 algebra is changed; in particular, all corrected analytic $e^n$ factors remain untouched because none of those estimates is an input here.

**Prior-art warning.** C. Helou and L. Haddad, “A note on a problem of Brocard-Ramanujan,” *Ramanujan Journal* **17** (2008), 155–161, DOI [10.1007/s11139-008-9139-8](https://doi.org/10.1007/s11139-008-9139-8), is bibliographically prior. Its [Penn State record](https://pure.psu.edu/en/publications/a-note-on-a-problem-of-brocard-ramanujan/) states that it gives infinite families of non-squares and simple non-square criteria via quadratic reciprocity. A secondary page also identifies the Wilson-shift identity and the $D_2=D_3=2$ specialization with that paper's Lemma 1.1, but the publisher full text redirected to authorization and was not read; that detailed attribution is therefore not treated as verified. No novelty or literature-priority claim is made for Theorem 1 or Corollary 1.2. The returned scoped result is the explicit quantifier/no-go analysis and its checked controls.

## 7. Actual executable controls

Run from this directory:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 modular_controls.py \
  > modular-controls.stdout 2> modular-controls.stderr
```

The final run used Python 3.12.14, exited `0`, and left stderr empty. Standard-library exact integer arithmetic was used throughout; primality was a complete sieve through $11000$, and square tests used `math.isqrt`, not floating point.

The script and final stdout establish:

1. **Direct identity comparisons:** for $1\le n\le200$, $1\le d\le30$ and resulting odd primes, $1232$ Wilson identities, $1171$ nondegenerate character comparisons, and $61$ degenerate comparisons passed.
2. **Positive controls:** $(n,x)=(4,5),(5,11),(7,71)$ each passed every applicable test with $d\le500$ ($94,93,92$ prime gaps respectively).
3. **Small-shift exclusions:** the $d=2,3$ contrapositive was checked directly for $p=3,5,11,13,19,29,37$.
4. **Wilson adverse controls:** $5,13,563$ were directly certified to satisfy $(p-1)!\equiv-1\pmod{p^2}$. At $n=p-1$, only $p=5$ gives a square among these three. In particular $N_{12}$ and $N_{562}$ are exact nonsquares; thus Wilson-prime necessity is not presented as sufficiency.
5. **Relaxed congruence adverse control:** $n=4,x=7$ satisfies the modulus condition but fails the product equation, as above.
6. **Explicit $D=5$ countermodel:** $n=721$; $722,\dots,726$ have nontrivial forced factors $2,3,4,5,6$, respectively, and $721!+1$ was certified nonsquare by `isqrt` ($5811$ bits). Its least Wilson-gap witness is $d=12$.
7. **General desert factors:** $300$ exact $(D,q)$ instances with $D\le100$ verified the factorization used in Theorem 2. This does not replace or limit the proof for all $D,q$.
8. **Exhaustive bounded sieve:** the exact domain and results in §5. No larger range and no asymptotic claim are asserted.

The retained output also records `ALL EXACT CONTROLS PASSED`. No Lean file was authored or compiled, no external computational sweep was replayed, and no unrun check is claimed. The canonical Lean statement, campaign files, ledger, reviews, admissions, releases, and other members' files were not edited.

## 8. Residual gap

The original fixed-$k$/fixed-$r$ coverage question and the consecutive-coprime Archimedean bound remain untouched. The modular theorem excludes explicit infinite sets of $n$, and Theorem 4 rules out a fixed-window completion of this particular sieve, but neither decides arbitrary large $n$. Even an eventual complete nonresidue sieve would settle square status rather than directly supply a cofactor-complexity bound; the present work supplies no such bound.
