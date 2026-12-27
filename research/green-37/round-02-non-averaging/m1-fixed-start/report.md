# Direct integer AP-cover route: an exact fixed-start obstruction

## Status and scope

This is **not a proof or refutation of Green 37**. It does not improve the
Katz–Tao transport constant $\alpha=1.675130870566\ldots$, does not give
$E_k\to1$, and does not change the fixed-$k$ lower exponent $1/\alpha$ (or its
$\alpha+\eta$ formulation). It isolates a sharp obstruction to the direct
multiscale/dilation approach I registered.

The new result is Theorem 1: even when an anchored difference set is contained
in $[N]$ and has polynomial size $N^{\beta+o(1)}$, its first $k-1$ dilations can
be housed in a set of only $(1+o(1))$ times its own cardinality. Consequently,
no fixed positive relative overhead is available from the fixed-start dilation
structure alone. A global AP-cover proof must instead use interactions between
different starts.

## Fixed-start decomposition

Let $A\subset\mathbb Z$ be finite and select, for each $d\in[N]$, a progression
$P_d=\{a_d+jd:0\le j<k\}\subset A$. For each distinct start $a$, put
$$D_a=\{d\in[N]:a_d=a\}.$$
These sets partition $[N]$, and
$$a+jD_a\subset A\qquad(1\le j\le k-1).$$
Thus, with $B_a=\bigcup_{j=1}^{k-1}jD_a$, we have $a+B_a\subset A$. A possible
route would be to prove that each $B_a$ is substantially larger than $D_a$ and
then sum over starts. The following theorem rules out the first step in every
polynomial-size regime below $N$.

## Theorem 1 (polynomial-size anchored countermodel)

Fix an integer $k\ge2$ and a real number $0<\beta<1$. For every sufficiently
large $N$ there are sets $D_N,B_N\subset[N]$ such that
$$B_N=\bigcup_{j=1}^{k-1}jD_N,$$
$$|D_N|=N^{\beta+o(1)},\qquad |B_N|=(1+o(1))|D_N|.$$
Moreover, $A_N=\{0\}\cup B_N$ satisfies
$$\{0,d,2d,\ldots,(k-1)d\}\subset A_N\quad\text{for every }d\in D_N,$$
and $|A_N|=(1+o(1))|D_N|$.

The implicit asymptotics are as $N\to\infty$ with $k,\beta$ fixed. In
particular, for no fixed $\delta>0$ can one assert
$|B_N|\ge(1+\delta)|D_N|$ under these hypotheses.

### Proof

Let $p_1,\ldots,p_r$ be the primes at most $k-1$ (with $r=0$ when $k=2$), and
put
$$V_p=\max_{1\le j\le k-1}v_p(j).$$
For an integer $t\ge2$, define the finite multiplicative template
$$T_t=\left\{\prod_{p\mid(k-1)!}p^{e_p}:0\le e_p<t\right\}.$$
Unique factorization gives $|T_t|=t^r$. Set
$$U_t=\bigcup_{j=1}^{k-1}jT_t.$$
If $d=\prod p^{e_p}\in T_t$ and $1\le j\le k-1$, then the exponent of $p$ in
$jd$ is at most $t-1+V_p$. Therefore
$$U_t\subset V_t:=\left\{\prod p^{f_p}:0\le f_p<t+V_p\right\},$$
and
$$|T_t|\le |U_t|\le \prod_p(t+V_p)
=t^r\prod_p(1+V_p/t). \tag{1}$$
Let $B_t=\max V_t$. Then $\log B_t=O_k(t)$.

Choose $\eta>0$ so that $\beta(1+\eta)<1$, and choose any integer function
$t=t(N)\to\infty$ with $t(N)=O(\log\log N)$ (for example,
$t=\max\{2,\lfloor\log\log N\rfloor\}$). Define
$$R=\left\lfloor\frac{N^\beta}{t^r}\right\rfloor,
\qquad Q=\lfloor R^{1+\eta}\rfloor.$$
Since $r$ is fixed and $t=N^{o(1)}$,
$$R=N^{\beta+o(1)},\qquad Rt^r=N^\beta+O(t^r)=N^{\beta+o(1)}. \tag{2}$$
Also $\log B_t=o(\log N)$, so $B_t=R^{o(1)}$ and
$$QB_t=N^{\beta(1+\eta)+o(1)}\le N$$
eventually. By the prime number theorem,
$$\pi(Q)-\pi(B_t)=(1+o(1))\frac{Q}{\log Q}>R$$
eventually: $\pi(B_t)\le B_t=R^{o(1)}$ is negligible compared with
$Q/\log Q=R^{1+\eta+o(1)}$. Choose $R$ distinct primes in $(B_t,Q]$, and call
their set $P_N$.

Define
$$D_N=P_NT_t=\{pd:p\in P_N,d\in T_t\},\qquad B_N=P_NU_t.$$
Every element is at most $QB_t\le N$. The prime factors in $P_N$ are greater
than every element of $U_t$. Hence unique factorization makes the maps
$P_N\times T_t\to D_N$ and $P_N\times U_t\to B_N$ injective: if
$pu=p'u'$, then $p=p'$ and $u=u'$. Consequently
$$|D_N|=R|T_t|=Rt^r=N^{\beta+o(1)},$$
$$B_N=\bigcup_{j=1}^{k-1}jD_N,\qquad |B_N|=R|U_t|.$$
Equation (1) and $t\to\infty$ now give
$$1\le\frac{|B_N|}{|D_N|}\le\prod_p(1+V_p/t)=1+o(1).$$
Finally, for $d=pu\in D_N$ and $1\le j\le k-1$, $ju\in U_t$, so
$jd=p(ju)\in B_N$. This proves the anchored-AP assertion and the cardinality
statement for $A_N$. $\square$

### Exact force of the obstruction

Theorem 1 is a countermodel to the proposed *local* implication
$$D\subset[N],\ |D|=N^{\beta+o(1)}
\quad\Longrightarrow\quad
\left|\bigcup_{j=1}^{k-1}jD\right|\ge(1+\delta)|D|$$
for any fixed $k$, $\beta<1$, and $\delta>0$. It is stronger than a sparse
geometric-progression example: the amplified construction has polynomially
many differences and diameter at most $N$.

It is **not** a counterexample to Green 37. The differences $D_N$ are only an
$N^{\beta+o(1)}$-sized subset of $[N]$, not all $N$ differences. Selecting one
AP per difference in a genuine cover additionally forces the sets $D_a$ to
partition $[N]$ and forces all $a+B_a$ to fit in the same set $A$. Theorem 1
says nothing about the necessary overlaps of these translated sets for
different starts $a$.

## A second AP-only closure, and why it does not amplify exponents

Write $hA$ for the $h$-fold sumset. If $A$ is a $k$-AP cover of $[N]$, then
$$hA\text{ is an }(h(k-1)+1)\text{-AP cover of }[N]. \tag{3}$$
Indeed, for each $d$, summing $h$ copies of the same selected progression gives
$$ha+\ell d\in hA\qquad(0\le\ell\le h(k-1)),$$
because every such $\ell$ is a sum of $h$ integers in $\{0,\ldots,k-1\}$.
Similarly, $A+A$ contains a $k$-AP of every difference $e+f\in[2,2N]$: sum the
selected AP for $e$ and the selected AP for $f$ term by term.

These identities are exact and AP-specific, but they do not improve the
exponent. From (3) one obtains only
$$m(N,h(k-1)+1)\le |hA|\le |A|^h.$$
If $L=h(k-1)+1$ and one has a lower bound $m(N,L)\ge N^{\beta_L}$, the
resulting conclusion for the original set is just
$$|A|\ge N^{\beta_L/h}.$$
Even an unproved endpoint $\beta_L\to1$ would give only $\beta_L/h\to0$ if one
let $h\to\infty$. The sum-difference version likewise supplies lower bounds on
$|A+A|$, not the upper bounds needed for a Plünnecke–Ruzsa amplification. Thus
this closure contains no cancellation of the $h$-fold size loss.

## Remaining obligation

The first unresolved mathematical point for this direct route is now exact:

> Prove a **cross-start overlap or distribution inequality** for the translated
> sets $a+B_a\subset A$, using that the $D_a$ partition all of $[N]$. It must
> yield $\log N\le E_k\log|A|+O_k(1)$ with $E_k\to1$, or at least a finite
> certificate with $E_k<\alpha$.

Theorem 1 shows that a start-by-start dilation-overhead estimate cannot supply
this inequality. Any candidate cross-start estimate must also be checked
against the Green–Ruzsa upper construction, whose fixed-$k$ deficit is only
$O(1/\log\log k)$.

## Controls and provenance

- Green–Ruzsa, *On the arithmetic Kakeya conjecture of Katz and Tao*,
  arXiv:1712.02108, §§2, 5, is the sourced background for the projection
  equivalence and the $O(1/\log\log k)$ upper-construction deficit. A local
  copy is `sources/green-ruzsa.pdf` and its text extraction.
- Theorem 1, the fixed-start decomposition, and closure (3) are my own direct
  deductions. The prime number theorem is the only external analytic input in
  Theorem 1; Chebyshev-type prime estimates with adjusted constants would also
  suffice.
- `verify_anchored.py` checks the template inclusion, cardinality bounds,
  unique-factorization amplification, and every asserted anchored AP in small
  exact instances. These computations are controls, not universal proofs.
- No $\eta=0$ Katz–Tao endpoint is assumed. No tensor-scale average is claimed
  to beat its best component. In particular, this report neither supplies
  $E_k\to1$ nor repackages the rejected averaging argument.
