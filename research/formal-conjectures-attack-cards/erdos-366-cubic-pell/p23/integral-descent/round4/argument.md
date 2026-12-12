# An all-height restriction on both endpoints

**Theorem.** If $N>0$ is powerful and $N+1$ is cube-full, some prime $p\ge23$ satisfies
$$
v_p(N)\equiv1\pmod2\qquad\text{or}\qquad v_p(N+1)\not\equiv0\pmod3 .
$$
In the first case its depth is at least three. In the second it is at least four. This concerns the original ordered pair with **no hypothesis on its Pell index**. The [earlier bound](../../../round2/argument.md) uses residues modulo three on both sides. The left conditions differ. Neither pair of restrictions alone implies the other.

## Reducing to finitely many binary cubics

Write
$$
L=N=B u^2,\qquad H=N+1=c h^3,
$$
where $B$ is squarefree, $c$ cube-free, and $u,h>0$. Thus $\gcd(B,c)=1$. The marks are exactly $B\mid u$ and $\operatorname{rad}(c)\mid h$. Primes of $u,h$ are unrestricted. Assume all primes of $Bc$ are at most 19. Each prime has four choices, namely absent, in $B$, or in $c$ to depth one or two. This gives $4^8=65536$ assignments.

Take $d^2=-B$ and the maximal order $O=\mathbb Z[w]$ of $\mathbb Q(d)$, with $w=(1+d)/2$ for $B\equiv3\pmod4$ and $w=d$ otherwise. Write $t=\operatorname{Tr}(w)\in\{0,1\}$, $n=\operatorname N(w)$ and $D=4n-t^2$ for the absolute discriminant. Form $\beta=(1+u d)/a$ with trace $2/a$ and norm $H/a^2=C k^3$.

| Case | Necessary condition | $a$ | $C$ | $k$ |
|---|---|---:|---:|---:|
| $H$ odd | $c$ odd | 1 | $c$ | $h$ |
| $8\mid H$, $4\nmid c$ | $B\equiv7\pmod8$ | 2 | $2c$ | $h/2$ |
| $8\mid H$, $4\mid c$ | $B\equiv7\pmod8$ | 2 | $c/4$ | $h$ |

The mark at 2 ensures these cases exhaust the question. For $8\mid H$, $Bu^2\equiv7\pmod8$ forces $u$ odd and $B\equiv7\pmod8$, and $h$ is even. Thus $\beta$ is integral in every row and $C$ is cube-free. The trace and norm are coprime, so $\beta$ and its conjugate generate coprime ideals. By the [same ideal argument](../round1/argument.md), $(\beta)=A J^3$ with $A$ primitive of norm $C$. Here primitive means that no rational prime divides the ideal. Every prime of $C$ must split. The test at odd primes is that $-B$ is a nonzero square modulo the prime. If $2\mid C$ it splits since $B\equiv7\pmod8$.

### All ideal classes and units

Use every reduced primitive positive form $(m,b,j)$ of discriminant $-D$ with the same boundary rule as in [round one](../round1/argument.md). The ideals
$$
I=(m,w-r),\qquad r=(t+b)/2,
$$
cover the ideal classes since $w-r=(-b+\sqrt{-D})/2$. Select a representative of $[J]$ and write $J=\lambda I$. Then $AI^3=(g)$ with $\operatorname N g=C m^3$ and $\beta=g\lambda^3$, as we can incorporate the unit into $g$. The [producer](mixed.py) enumerates all possible generators up to sign by
$$
g=(X-tY)/2+Y w,\qquad X^2+D Y^2=4 C m^3.
$$
Take $Y\ge0$ and both signs of $X$ when $Y>0$. At $Y=0$ take $X>0$. The opposite overall sign can always go into $\lambda$. This includes all unit choices for $B=1,3$ without any assumption that all units are cubes.

As $I^{-1}=\bar I/m$, put $v=(t-r-w)/m$. Test all four products $g v^i$, $0\le i\le3$, for integrality and the gcd of their eight integer coordinates for equality to one. They span $gI^{-3}$ additively, so these tests are exactly integrality and primitivity of $A$. Every possible $\lambda$ belongs to $I^{-1}=\mathbb Z+\mathbb Z v$. The required equation is
$$
T(x,y)=\operatorname{Tr}(g(x+yv)^3)=2/a.
$$
The code checks the discriminant $27D^3 C^2$ of every form. In particular this never vanishes. Even when $C=1$ and the form factors, an integral solution still has to be retained.

### Reconstruction and controls

The [GP program](exhaust.gp) uses the [unconditional Thue setting](https://pari.math.u-bordeaux.fr/dochtml/html/Polynomials_and_power_series.html#thueinit) on every selected form. If the leading coefficient vanishes, replace $(x,y)$ by $(X,Y+sX)$ with the first $1\le s\le3$ for which $T(1,s)\ne0$. This exists since $T(1,0)=0$ and $T$ is a nonzero cubic. The integral shear is reversible. For instance $B=c=1$, $g=i$, $\lambda=x-iy$ yields $T=6x^2 y-2y^3$. Its sole integral solution at trace two is $(0,-1)$, giving $u=0$ and thus a rejected start.

For every returned pair the checker substitutes into the **original** trace form. If $U$ is the coefficient of $w$ in $g(x+yv)^3$, then $u=|a U|/(1+t)$. The inverse checks integrality, positivity, the chosen parity, $H=1+Bu^2=ch^3$ by exact cube root, and both divisibilities. Conjugate solutions and duplicate starts are merged only after reconstruction.

## What the two calculations cover

* **Through 17**, the only reductions after form construction are tests of $T=2/a$ on all residue pairs modulo 9, 7, 13 and 19 in order. They remove 7,095 of 8,383 forms. Solving the remaining 1,288 gives 341 integral pairs, including 131 zero starts. Up to sign and repetitions the remaining 210 recover [93 positive starts](through17.json) with the correct parity at every height. These include every unmarked start satisfying the coefficient and parity restrictions. Exactly 86 are at most a million, agreeing individually with the [direct enumeration](mixed-panel.json). Twelve pass only the left mark and sixteen pass only the right mark. The other 65 pass neither.
* **Through 19**, the parity choices give 43,136 rows. Splitting removes 37,856, and 326 of the remaining 5,280 have no compatible class. The 33,855 forms are [screened](screen.py) first for compatible $1+Bu^2=ch^3$ residues with both divisibilities at each prime through 19, using 8 at 2, 9 at 3 and the prime otherwise. Then test the trace form at 9, 7, 13 and 19. At a prime a primitive pair is up to unit scaling $(1,y)$ or $(0,1)$. At 9 include $(3,1),(6,1)$ as well. The right side is a unit at these places so every solution is primitive there. Homogeneity accounts for the cube of the scaling factor. The 2,354 surviving forms give [533 integral pairs](through19.json). Removing 259 zero starts leaves 274 reconstructions and 127 distinct starts. Eighteen pass only the left mark and fourteen pass only the right mark. The other 95 fail both. This second list is exhaustive for possible **marked** solutions. The extra filters can discard unmarked starts.

The [class group check](count-review.md) computes counts independently in certified class groups. A [second construction](rec.gp) solves for the ideal classes coordinate by coordinate and uses new ideal bases. The [comparison](check_reduced.py) agrees on the number of survivors within every coefficient and parity row. The [direct affine test](direct_screen.py) also reproduces all 33,855 decisions without the projective reduction. The [cross-check](crosscheck.py) tests the individual starts against [directly generated endpoints](mixed_panel.py), the table digests, inverse and adverse controls. The complete integral-solution step depends on PARI/GP 2.17.3.

### Execution history

Some initial multithreaded GP batches stalled at different positions, including a job with file input. No partial batch supplies a count. The first unfiltered run through 17 stalled before returning form 3,950, which is independently impossible modulo both 7 and 13. The retained calculation applies the same trace tests to the entire domain. The final replay uses regular file input, [one GP thread and fatal errors](https://pari.math.u-bordeaux.fr/dochtml/html/GP_defaults.html#nbthreads). It checks the process status, empty diagnostics and every answer index. The precise cause of the stalls was not established.
