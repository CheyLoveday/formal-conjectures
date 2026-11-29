# A343099 — consolidated proof, dependency map, and audit

29 November 2026. Consumer: [erdos-code #339](https://github.com/CheyLoveday/erdos-code/issues/339).

**Disposition: the exact OMA theorem remains open in this package.** The mathematical reductions, finite computation, and source candidates have been consolidated and independently reviewed in three complementary tracks. There is no complete, accepted Lean proof or disproof. The unresolved quadratic L-function sign is a mathematical supplier; several other established or reconstructed mathematical steps still need Lean implementations and their source bridges. Compilation of a conditional implication does not discharge its premises.

This document gives the full selected argument, with every substantive supplier identified. The original source packages are retained unchanged. Two diagnosed tactic defects are repaired only in `candidate/PrimeLift.lean`. Every new or supplied source candidate in this package is **UNCOMPILED in this review**. The owner's four focused Modal checks for the earlier H2 assembly and completed H4 are retained as owner-reported evidence; the repaired source and receipts were not available here.

## 1. Frozen target and definitions

The target is the statement registered at `lefttosolve2/open-math-agents@67bdb5b869f286a4459acd597ccc87ab04a6f6de`, file `statements/oeis-a343099.lean`, blob `6dfed3675af86c6d6841a2676fbc66831d2e4665`.

Let

\[
\operatorname{Rep}(n)\iff \exists a,b,c\in\mathbb N,\quad
a<b<c,\quad n=(2a+1)^2+(2b+1)^2+(2c+1)^2.
\]

Thus the represented squares are positive, odd, and pairwise distinct. Define

\[
E=\{3,11,19,27,43,51,67,99,123,163,187,267,627\},
\quad
C=\{3,11,19,43,51,67,123,163,187,267,627\}.
\]

The exact goal is

\[
\forall n\in\mathbb N,\quad n\equiv3\pmod8\implies
\bigl(\operatorname{Rep}(n)\iff n\notin E\bigr).
\tag{T}
\]

Call $d$ **bad** when $d\equiv3\pmod8$ and $\neg\operatorname{Rep}(d)$. Put $B=100000000$, $\sigma=31/32$, and $k=\omega(d)$, the number of distinct prime divisors. The two structural obstructions are

\[
\begin{aligned}
\operatorname{Support}(d)&:\quad p\mid d,\ p\text{ prime}\ \Longrightarrow\ p\equiv1\text{ or }3\pmod8;\\
\operatorname{NoSmallSplit}(d)&:\quad q\text{ odd prime},\ 4q^2<d,
\ 0<r<q\ \Longrightarrow\ r^2+d\not\equiv0\pmod q.
\end{aligned}
\]

The strict inequality $4q^2<d$, nonzero root condition, and the distinction between $C$ and $E$ are essential.

### Concrete reduced-form count

For $d>0$, let $\mathcal F(d)$ consist of integer triples $(a,b,c)$ satisfying

\[
1\le a,c\le d,\quad -d\le b\le d,\quad
-a<b\le a\le c,\quad (a=c\Rightarrow b\ge0),
\]
\[
4ac-b^2=d,\qquad \gcd(a,|b|,c)=1.
\]

Write $Q_F(x,y)=ax^2+bxy+cy^2$ and $h(d)=|\mathcal F(d)|$. This is the actual finite count in the supplied H2 and FormReduction sources. Replacing it by an ideal class number requires an explicit equality theorem; terminology alone is not a bridge.

### Concrete analytic objects

For squarefree $d\equiv3\pmod8$, set

\[
\chi_d(m)=\left(\frac m d\right),\quad
S_d(x)=\sum_{1\le m\le x}\chi_d(m),\quad
a_d(n)=\sum_{m\mid n}\chi_d(m),\quad
A_d(x)=\sum_{1\le n\le x}a_d(n).
\]

All sums here are ordered finite sums. For $s>0$, define

\[
L_d(s)=s\int_1^\infty S_d(t)t^{-s-1}\,dt,
\quad \ell_d=L_d(1),\quad E_d(x)=A_d(x)-\ell_dx.
\]

This is the supplied `Lreal`, not an unordered Lean `tsum` at a conditionally convergent exponent. Equality with Mathlib's complex `DirichletCharacter.LFunction` is a separate source bridge if the external zero-free route is used.

## 2. Final dependency map

All incoming dependencies in the selected route are **AND** requirements. The two ways to supply the sign described in §7 are alternatives, an **OR**. Neither sign supplier is discharged by this package.

```mermaid
flowchart TD
    G["Gauss supplier + structural counting"] --> U["Upper form count"]
    G --> O["Support + no small split"]
    U --> B["Squarefree cutoff d < 10^8"]
    O --> B
    A["Finite density + real Abel + OPEN L-sign"] --> B
    B --> C["H3 finite certificate: d in core set"]
    O --> C
    C --> L["Direct square-multiplier lifting"]
    D["Squarefree descent"] --> L
    L --> T["Exact original equivalence"]
    E["Thirteen finite exclusions"] --> T
```

There are three distinct structural conclusions:

| Conclusion | Consumer | Exact role |
|---|---|---|
| $h(d)\le2^{k-1}$ | H2 | Upper count sufficient for the analytic contradiction |
| $h(d)\ge2^{k-1}$, with the boundary forms constructed injectively | H1 obstruction proof | Forces saturation when combined with the upper count |
| `Support(d) ∧ NoSmallSplit(d)` | H2/H3 | Support controls prime growth; both obstructions feed the finite sieve |

The literal `A343099Lift.H1SF` supplies only the third row. It does **not** supply the count needed by H2. The source's earlier `MinimalCount` equality is stronger than H2 needs, but can supply its upper bound once proved.

The selected simplifications are:

| Earlier requirement | Selected replacement | Consequence |
|---|---|---|
| Gauss/order theory for nonsquarefree integers | Direct square-multiplier construction | Gauss supplier needed only for squarefree $d>3$ |
| Exact $\ell_d\sqrt d=\pi h(d)$ | Finite upper bound $\ell_d\sqrt d\le(18/5)h(d)$ | No uniqueness/automorphism/area-limit theorem in density branch |
| Complex zeta sign and continuation | Real alternating convolution and Abel identity | Separate zeta dependency removed |
| $L_d(1)>0$ in the zero-free-to-sign route | $L_d(2)\ge1/4$ | Avoids relying on the superseded exact density identity |

Tatuzawa is not a dependency of the selected route. The newer 128-constant route has not inherited the earlier conditional 112-constant Modal checks.

## 3. Top-level Lamport-Plus proof

**ASSUME** the structural suppliers of §4, the analytic cutoff of §§5–7, the finite H3 certificate of §8, and the direct lifting theorem of §9, with their exact contracts.

**PROVE** (T).

### ⟨1⟩1. Exceptions are not represented

Every $e\in E$ is below 628. If $e=(2a+1)^2+(2b+1)^2+(2c+1)^2$ with $a<b<c$, then $c<13$, since $c\ge13$ gives a summand at least $27^2=729$. Hence $a,b,c\in\{0,\ldots,12\}$. The complete finite check of the strictly increasing triples excludes every $e\in E$. This proves `exceptionsNotRepresented`, and therefore the forward direction of (T).

### ⟨1⟩2. Reduce an arbitrary bad integer to its squarefree part

**TAKE** $n\equiv3\pmod8$ with $\neg\operatorname{Rep}(n)$. Since $n>0$, choose $d,f>0$ with $d$ squarefree and $n=df^2$. Oddness of $n$ forces $f$ odd. Thus $f^2\equiv1\pmod8$ and $d\equiv3\pmod8$.

If $d$ had a representation by distinct positive odd squares, multiplying its three roots by the positive odd integer $f$ would represent $n$ with distinct positive odd roots. Therefore $d$ is bad.

### ⟨1⟩3. Place the squarefree part in the core set

By §4, $d$ satisfies `Support` and `NoSmallSplit`. By the analytic argument, $d<B$. The H3 certificate then gives $d\in C$. The special value $d=3$ is covered by its direct structural verification, not by the $24h\le r_3$ formula.

### ⟨1⟩4. Lift from the core set

By §9, for $d\in C$, $f>0$ odd and $\neg\operatorname{Rep}(df^2)$, one has $df^2\in E$. Hence $n\in E$.

### ⟨1⟩5. QED

We have shown $\neg\operatorname{Rep}(n)\Rightarrow n\in E$ on the specified residue class and separately $n\in E\Rightarrow\neg\operatorname{Rep}(n)$. This is exactly (T). Its source-level assembly is `A343099Lift.assemble_squarefree`, conditional on `H1SF`, `H2`, `H3`.

## 4. Squarefree structural argument

### S1. Exact Gauss supplier — formal obligation

For squarefree $d>3$, $d\equiv3\pmod8$, let $r_3(d)$ count all signed ordered integer triples with squared norm $d$. The sufficient classical input is

\[
24h(d)\le r_3(d). \tag{G}
\]

Gauss's equality gives this, since squarefree representations are primitive. [Voight, Theorem 30.1.3, printed p.494](https://jvoight.github.io/quat/quat-book-v0.9.14.pdf) states the relevant formula and identifies the class number with the reduced primitive form count. The concrete Lean version and its conventions remain open. At $d=3$, $r_3(3)=8$, so the factor 24 formula must not be applied.

### S2. Count repeated-coordinate representations

**ASSUME** $d$ is squarefree, bad, $d>3$, and $d\equiv3\pmod8$. Every three-square representation has odd, nonzero coordinates, by reduction modulo 8. Badness forces two equal absolute coordinates. Three equal absolute coordinates would give $d=3a^2$, contradicting squarefreeness and $d>3$.

Let $T(d)$ count positive pairs $(a,b)$ with $2a^2+b^2=d$. Such a pair is primitive: a common prime divisor of $a,b$ would have its square dividing $d$. Also $a\ne b$. Each pair contributes three positions for the singleton coordinate and eight independent sign choices. Consequently

\[
r_3(d)=24T(d),\qquad h(d)\le T(d) \quad\text{by (G)}.
\]

### S3. Inject repeated pairs into pairs of roots of −2

For every such pair, $a$ and $b$ are units modulo $d$: if a prime dividing $d$ divided either one, the norm equation would force it to divide the other. Thus

\[
\{ba^{-1},-ba^{-1}\}\subseteq\{z\bmod d:z^2\equiv-2\pmod d\}
\]

is a pair of distinct roots. For two pairs $(a,b),(c,e)$ with the same root pair, $d\mid bc-ae$ or $d\mid bc+ae$. The identity

\[
(be-2ac)^2+2(bc+ae)^2=d^2
\]

gives $0<bc+ae<d$, and hence $|bc-ae|<d$. The plus divisibility is impossible; the minus divisibility gives $bc=ae$. Equality of positive primitive ratios gives $a=c,b=e$. This proves the injection into unordered sign pairs.

Since $d$ is squarefree and odd, CRT and the quadratic root bound over each prime field give at most $2^k$ roots of −2 modulo $d$. The sign involution has no fixed point on these unit roots. Therefore

\[
T(d)\le2^{k-1},\qquad h(d)\le2^{k-1}. \tag{U}
\]

The integral collision identity is in `A343099FormReduction.repeated_collision`. The modular inverse construction, primitive-ratio recovery, orbit count, and CRT cardinality assembly are still formal obligations.

### S4. Boundary lower bound and recoverable factor pairs

For every factor pair $u<v$, $uv=d$, define

\[
F(u,v)=
\begin{cases}
(u,u,(u+v)/4),&v\ge3u,\\
((u+v)/4,(v-u)/2,(u+v)/4),&v<3u.
\end{cases}
\]

The coefficients are integers because $u,v$ are odd and $uv\equiv3\pmod4$. The discriminant identity is $4ac-b^2=d$. Both branches satisfy the canonical inequalities; squarefreeness gives primitivity. In the first branch recover $(u,v)=(a,4c-a)$. In the second recover $(u,v)=(2a-b,2a+b)$. The branches are separated by $a=b$ versus $a=c,b<a$; the equality $v=3u$ belongs only to the first branch, and an all-equal primitive form occurs only at $d=3$, already separated.

Allocating the $k\ge1$ prime factors between two sides yields $2^k$ ordered coprime factor pairs. There is no equal pair because $d$ is not a square. Thus there are $2^{k-1}$ unordered pairs, and

\[
h(d)\ge2^{k-1}. \tag{Bdy}
\]

Together (U) and (Bdy) imply equality and saturation: the boundary construction exhausts $\mathcal F(d)$. The source `boundary_properties` gives the local construction and recovery; the finite powerset/cardinality proof remains to be assembled.

### S5. Support

The boundary lower bound gives $h(d)>0$, so (G) and the orbit count give $T(d)>0$. Choose a repeated pair and reduce its −2 root modulo every prime $p\mid d$. The supplementary quadratic reciprocity law gives

\[
\left(\frac{-2}{p}\right)=1\iff p\equiv1\text{ or }3\pmod8.
\]

This proves `Support(d)`. The $d=3$ case is direct.

### S6. No small splitting prime

Suppose $q$ is an odd prime, $4q^2<d$, and $0<r<q$ with $r^2+d\equiv0\pmod q$. Choose the odd number $b=r$ or $r-q$, so $-q<b<q$. Then $b^2+d$ is divisible by both 4 and $q$, hence by $4q$. Set $c=(b^2+d)/(4q)$. The form $(q,b,c)$ has discriminant $-d$, is primitive by squarefreeness, and is strictly interior:

\[
-q<b<q<c.
\]

It is not in either boundary branch. This contradicts the saturation from S4. Thus `NoSmallSplit(d)`. For $d=3$, the size guard cannot hold. `interior_form` supplies a proof candidate for the local form facts; the quotient, parity, and cardinality contradiction need formal assembly.

## 5. Finite density bound

This branch needs only a one-sided root-to-vector injection. It does not require uniqueness of a reduced representative.

### D1. Oriented reduction

For an integral form $Q=[a,b,c]$ with $a>0$, $4ac-b^2>0$, shear with

\[
t=\left\lfloor\frac{a-b}{2a}\right\rfloor,
\quad b'=b+2at,\quad c'=at^2+bt+c.
\]

Then $-a<b'\le a$ and $c'>0$. If $c'<a$, swap to $[c',-b',a]$ and recurse on the strictly smaller positive leading coefficient. Otherwise the form is reduced, except that $a=c',b'<0$ is corrected by one final oriented swap.

Record every step by a determinant-one integer change of basis. The source `Pullback` carries the actual equality of quadratic polynomials, not merely an equality of discriminants. For a canonical form, $b^2\le a^2\le ac$ gives $d=4ac-b^2\ge3ac$, so the coefficient box defining $\mathcal F(d)$ is valid. Squarefree discriminant forces the gcd of coefficients to be 1.

### D2. Root roster and finite injection

For $m\ge1$, let

\[
R_d(m)=\#\{0\le r<m:r^2+r+(d+1)/4\equiv0\pmod m\}.
\]

A root gives the integral form $[m,2r+1,((2r+1)^2+d)/(4m)]$. Oriented reduction produces $F\in\mathcal F(d)$ and an oriented basis $v,w\in\mathbb Z^2$ with

\[
\det(v,w)=1,\quad Q_F(v)=m,\quad P_F(v,w)=2r+1.
\]

Here $P_F$ is the polar bilinear form. Use the two vectors $v,-v$, with companions $w,-w$. If two roots choose the same $F,v$, any two oriented companions differ by $jv$, $j\in\mathbb Z$. Their polar values differ by $2mj$. Consequently the roots differ by a multiple of $m$, and their ranges force equality. This remains true after either sign choice.

For $g^2\mid n$, scale the selected primitive vector of norm $n/g^2$ by $g>0$. The gcd of its coordinates recovers $g$, and its norm recovers $n$. We therefore obtain an injection of the finite root roster, giving

\[
2\sum_{1\le n\le X}\sum_{g^2\mid n}R_d(n/g^2)
\le\sum_{F\in\mathcal F(d)}N_F(X), \tag{I}
\]

where $N_F(X)$ may count all lattice points with $Q_F\le X$; including zero is harmless. In Lean it suffices to count the finite image roster in each form. A separate finiteness proof for the entire lattice sublevel set is optional, not a required dependency.

### D3. Local root table and divisor coefficients

CRT makes $R_d$ multiplicative. At odd unramified $p$, there are $1+\chi_d(p)$ roots modulo $p$, and the nonzero derivative gives unique lifts to every higher power. At ramified $p\mid d$, there is one root modulo $p$ and none modulo $p^2$, because $d$ is squarefree. At $p=2$, there are no roots: $(d+1)/4$ is odd and $r(r+1)$ is even. Also $R_d(1)=1$.

The prime-power table then yields

\[
\sum_{g^2\mid n}R_d(n/g^2)=a_d(n),\qquad a_d(n)\ge0,\quad a_d(1)=1.
\]

Thus (I) becomes $2A_d(X)\le\sum_F N_F(X)$. The negative control $d=27$, where the ramified root table fails, confirms the role of squarefreeness. The concrete CRT/Hensel/Jacobi theorem and finite cardinality injection are open in Lean.

### D4. Four-strip lattice bound

For $F=[a,b,c]\in\mathcal F(d)$ and $X>0$, put

\[
U=\sqrt{X/a},\qquad V=2\sqrt{aX/d}.
\]

Completing the square gives

\[
Q_F(x,y)/X=\left(\frac{x+(b/2a)y}{U}\right)^2+(y/V)^2.
\]

Partition each sign of the normalized height $|y|/V\in[0,1]$ into four closed bands of length $1/4$. Their horizontal half-width factors are bounded by $1,1,7/8,2/3$, whose sum is $85/24$. Overlap at endpoints only enlarges an upper bound.

An interval of length $t$ contains at most $t+1$ integers. Each signed band therefore contains at most $(V/4+1)(2Uw+1)$ points, with the horizontal interval allowed to depend on $y$. Summing eight bands gives

\[
N_F(X)\le(V/2+2)(2U\cdot85/24+4)
\le\frac{85}{12}\frac{X}{\sqrt d}+19\sqrt X+8. \tag{Strip}
\]

The last inequality uses $UV=2X/\sqrt d$, $U\le\sqrt X$, $V\le2\sqrt X$, and $1\le a\le d$. Its source is `A343099FiniteDensity.form_count`, built from integer intervals and finite fibres.

### D5. Single finite scale $X=d^4$

Use the hyperbola bound from §6 and the count above at precisely $X=d^4$. With $r=\sqrt d$, $h=h(d)\ge1$,

\[
2A_d(d^4)\le h\left(\frac{85}{12}\frac{d^4}{r}+19d^2+8\right),
\qquad d^4\ell_d\le A_d(d^4)+2d^2r+d/2.
\]

The principal form $[1,1,(d+1)/4]$ supplies $h\ge1$. Multiplying by $2r$, using $r^2=d$, $r\le d$, and absorbing the error terms gives

\[
2d^4\ell_dr\le h\left(\frac{85}{12}d^4+32d^3\right).
\]

Since $d\ge B$, $32\le(7/60)d$. Division by $2d^4>0$ gives

\[
\boxed{\ell_d\sqrt d\le\frac{18}{5}h(d).} \tag{Density}
\]

`finite_density_bound` contains a proof candidate for the numerical implication from its two explicit input inequalities. It is not itself the concrete root-count or hyperbola proof. This upper bound supplies no positive lower bound for $\ell_d$.

## 6. Hyperbola and real Abel comparison

### A1. Character bounds and ordered Abel sums

The Jacobi character is real, odd, periodic modulo $d$, and has mean zero over a period. A remainder block and its complementary block give $|S_d(x)|\le d/2$. Finite Abel summation gives, for a coefficient sequence $f$ with bounded partial sums $|S_f|\le K$,

\[
\left|\sum_{U<n\le V}f(n)n^{-s}\right|\le2K U^{-s}\qquad(s>0,\ V\ge U\ge1).
\]

Thus the ordered series converges to the stated Abel integral. This argument must be implemented using limits of ordered partial sums; conditional convergence does not justify `Summable` in an unordered real series.

### A2. Concrete hyperbola error

For $x\ge d$, take $U=\sqrt{dx}$, $V=x/U$, $J=\lfloor V\rfloor$. Splitting the pairs $mj\le x$ at $m\le U$ gives

\[
A_d(x)=\sum_{m\le U}\chi_d(m)\lfloor x/m\rfloor+
\sum_{j\le J}\bigl(S_d(x/j)-S_d(U)\bigr).
\]

Let $R=\sum_{m\le U}\chi_d(m)(\lfloor x/m\rfloor-x/m)$. Abel summation and subtraction of $x\ell_d$ give the exact identity

\[
E_d(x)=R+\sum_{j\le J}S_d(x/j)+(V-J)S_d(U)
-x\int_U^\infty S_d(t)t^{-2}\,dt.
\]

Bound these four terms by $U,(d/2)V,d/2,(d/2)V$, respectively. Since $dV=U$,

\[
|E_d(x)|\le2\sqrt{dx}+d/2,
\quad |E_d(x)|\le(9/4)\sqrt{dx}\quad(x\ge4d). \tag{HB}
\]

The supplied `hyperbola_error_core` handles only the final triangle inequality; the concrete identity, integrability, and actual bounds remain application obligations.

### A3. Alternating convolution removes the pole

Set $b(n)=(-1)^{n-1}$ for $n\ge1$, $B_b(x)=\sum_{n\le x}b(n)\in\{0,1\}$, and

\[
\eta(s)=s\int_1^\infty B_b(t)t^{-s-1}\,dt\ge0.
\]

For $c=b*\chi_d$, direct divisor reindexing gives

\[
c(n)=a_d(n)-2\mathbf1_{2\mid n}a_d(n/2),\quad
C(x)=A_d(x)-2A_d(x/2)=E_d(x)-2E_d(x/2).
\]

The coefficient identity is exact at integers; the real version uses the exact floor relation, not a rounding estimate. The last equality cancels the linear term.

### A4. Ordered product

For $1/2<s<1$, split the weighted pairs $mj\le X$ at $m\le\sqrt X$. The bounded Abel tails in A1 show that the ordered partial sum of $c(n)n^{-s}$ tends to $\eta(s)L_d(s)$. The two error terms are bounded by

\[
2K_bX^{1/2-s},\qquad
\frac{2K_\chi}{1-s}X^{1/2-s}.
\]

Both tend to zero. This is a finite hyperbola argument followed by a limit; it does not rearrange two conditionally convergent infinite sums.

### A5. Real identity with the endpoint correction

Since $C(x)=O_d(\sqrt x)$, Abel summation gives

\[
\eta(s)L_d(s)=s\int_1^\infty C(t)t^{-s-1}\,dt.
\]

Let $I=\int_1^\infty E_d(t)t^{-s-1}\,dt$. Substitution $t=2v$ introduces

\[
J=\int_{1/2}^1 E_d(v)v^{-s-1}\,dv
=-\ell_d\frac{1-2^{s-1}}{1-s},
\]

because $A_d(v)=0$ for $v<1$. It follows that

\[
F_d(s):=\frac{\eta(s)L_d(s)}{1-2^{1-s}}
=-\frac{s\ell_d}{1-s}+s\int_1^\infty E_d(t)t^{-s-1}\,dt. \tag{RA}
\]

The correction $J$ is necessary. Omitting it loses the main term. For $s<1$, the denominator in $F_d(s)$ is negative, so $L_d(s)\ge0\Rightarrow F_d(s)\le0$.

### A6. Fixed comparison at $31/32$

Choose $u>0$ with $u^{64}=d$, and set $X=u^{96}=d^{3/2}\ge4d$. Split (RA) at $X$, use $A_d(t)\ge1$ on $[1,X]$ and (HB) on the tail. The result is

\[
F_d(31/32)\ge
1-u^{-93}-\frac94\frac{31}{15}u^{-13}-31\ell_du^3. \tag{Cmp}
\]

For $d\ge B$, exact integer comparisons give $u^{13}>40$ and $u^{93}>1000$. The two small errors total less than

\[
\frac1{1000}+\frac94\frac{31}{15}\frac1{40}
=\frac{469}{4000}<\frac18.
\]

If $F_d(31/32)\le0$, then $7/8<31\ell_du^3$. Multiplying by $u^{29}>0$, and using (Density),

\[
\frac78u^{29}<31\ell_du^{32}\le\frac{558}{5}h(d)<112h(d).
\]

Hence

\[
\boxed{d^{29}<(128h(d))^{64}.} \tag{Small}
\]

### A7. Prime growth gives the opposite inequality

Under `Support(d)`, the permitted primes below 59 are $3,11,17,19,41,43$, with product $P=18791817$. Put $m=\max(k-6,0)$. Squarefreeness gives $d=\prod_{p\mid d}p$. Padding the missing small primes against larger factors gives $d\ge P59^m$ when $k\ge7$. Since $59P=1108717203>8B$ and $59\ge8$,

\[
d\ge B8^m\quad\text{for all }k,
\qquad h(d)\le2^{k-1}\le32\,2^m.
\]

The exact integer inequalities

\[
(128\cdot32)^{64}<B^{29},\qquad 2^{64}\le8^{29}
\]

imply $(128h(d))^{64}<d^{29}$, contradicting (Small). Thus the sign input of §7, together with the preceding suppliers, proves H2: every squarefree bad $d$ is below $B$. The 128 constant leaves positive slack; the largest allowable constant for this numerical comparison is approximately 131.780157.

## 7. The unresolved sign, and the corrected external route

### SIG. Direct supplier

The actual needed mathematical input is

\[
\forall d,\quad d\text{ squarefree},\ d\equiv3\pmod8,
\ d\ge B,\ \neg\operatorname{Rep}(d),\ \operatorname{Support}(d)
\ \Longrightarrow\ L_d(31/32)\ge0. \tag{SIG}
\]

The earlier source `CandidateSign` omits `Support`, and is therefore a stronger sufficient supplier. A proof of either version closes the sign step. This package contains no independent proof of (SIG), and finite tests cannot establish it for unbounded $d$.

### EP. Positive endpoint independent of the density identity

For any real sequence with $\chi(1)=1$, $|\chi(n)|\le1$, and $N\ge2$,

\[
\sum_{n=2}^N\frac1{n^2}
\le\frac14+\sum_{n=3}^N\frac1{n(n-1)}
=\frac34-\frac1N.
\]

Consequently

\[
\sum_{n=1}^N\frac{\chi(n)}{n^2}\ge\frac14+\frac1N,
\qquad L_d(2)\ge\frac14>0.
\tag{EP}
\]

The last step uses the absolutely convergent ordered series and its Abel-integral equality. This proof needs neither Euler products nor a zeta value. Bounded $S_d$ supplies a common integrable dominator on $s\in[31/32,2]$, giving continuity of $L_d(s)$.

Thus, **if** $L_d$ is nonzero throughout $[31/32,2]$, continuity and (EP) force $L_d(31/32)>0$. Conversely, the large-bad contradiction in §6 forces $L_d(31/32)<0$; continuity then gives a zero in **$(31/32,2)$**. The stronger old interval $(31/32,1)$ requires an independent $L_d(1)>0$ theorem, which the selected upper density bound does not supply.

### ZF. Exact external source and admissibility boundary

The pinned [OpenAI `Nonvanishing.lean` declaration](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean) asserts Dirichlet L-function nonvanishing in $\Re s>7/8$, away from the principal-character pole. Its exact source pin and declaration were re-read. A use of that statement supplies the required interval nonvanishing **after** proving that the actual nonprincipal quadratic character and the actual Abel integral agree with its objects. Oddness $\chi_d(-1)=-1$ excludes the principal character.

This identifies a cited external theorem route at the mathematical level. It is **not** an admissible OMA Lean dependency in the pinned checker: the required initial statement import may be followed by Mathlib imports, not an `OAI.*` module. No direct port was made, and no reconstruction of the external zero-free proof is supplied. Earlier independent checker reports concerning that external project are provenance, not a replay of this application.

Accordingly the final dependency graph keeps (SIG), or an admissible replacement for ZF with its bridges, open. A proof of nonvanishing at the single point $31/32$ would not establish the sign.

## 8. H3: complete finite coverage below $10^8$

The certificate proves the stronger statement with $9\nmid d$ in place of squarefreeness. Its other hypotheses are the exact residue, cutoff, support, and no-small-split predicates. Squarefreeness then supplies $9\nmid d$.

### C1. Local rules

Use the 22 odd primes $3,5,\ldots,83$. A residue is rejected either because it is zero at a forbidden-support prime $q\equiv5,7\pmod8$, or because a nonzero square root of $-d$ exists modulo $q$. In the low range the latter test is used only when $4q^2<d$. The source supplies ordinary `decide` proof candidates for each literal mask's one-sided validity; the Python generator is not a trusted axiom.

### C2. Low cover

The common high threshold is $27557=4\cdot83^2+1$. Below it, write $d=8i+3$, $0\le i<3445$. Decompose $i=128b+j$, $b<27,j<128$. The 27 finite blocks cover 3456 padded indices; they reject a candidate or place it in $C$. Nothing is lost at the nonaligned threshold.

### C3. High cover and quotient invariant

The base modulus is $27720=8\cdot9\cdot5\cdot7\cdot11$, with 180 literal seeds. Equality of the seed list with the complete filter is another `decide` obligation. If $d=a+mk$, choose $j=k\bmod q$, $k'=k\mathbin{\mathrm{div}}q$. Then

\[
d=(a+mj)+(mq)k',\qquad d\equiv a+mj\pmod q.
\]

This carries the **same actual integer** through the radix lifts $q=13,17,19$. Their moduli and allowed-residue counts are

| Modulus | Residues |
|---:|---:|
| 27720 | 180 |
| 360360 | 1080 |
| 6126120 | 9720 |
| 116396280 | 97200 |

The final modulus exceeds $10^8$. The residual quotient is therefore zero for an actual candidate, so its terminal representative equals $d$ itself. Every such high representative is rejected by a remaining prime from 23 through 83. The 180 high shard theorems, 27 low shard theorems, and 22 mask theorems feed the universal coverage proof.

### C4. Executed scope and formal boundary

The supplied finite replay and a newly written independent inverse-CRT checker agree. The covered arithmetic progression has 12,500,000 integers. The high sieve leaves 83,493 actual integers to which independent direct-root/support exclusion witnesses were applied; all are excluded. The 3,445 low integers leave exactly $C$.

The source is regenerated byte-for-byte. Adverse controls include deleting prime 83 (high survivor 96,295,483), withdrawing the $9\nmid d$ guard, accepting zero roots as split, dropping the strict threshold, corrupting a mask, and removing 627 from the core list. Each is detected in the intended finite check.

These are exact computational results with coverage arguments. The Lean `decide` goals, performance, transitive axiom audit, and OMA acceptance remain unexecuted here.

## 9. Direct square-multiplier lifting

For every $d\in C$ and odd prime $p$,

\[
\operatorname{Rep}(dp^2)
\quad\text{unless }(d,p)=(3,3)\text{ or }(11,3). \tag{PL}
\]

Every core has a fixed primitive representation $d=2a^2+b^2$. Two exhaustive prime cases prove (PL).

### L1. Split primes: a norm-two representation

If $-2$ has a square root $r\bmod p$, take $m=\lfloor\sqrt p\rfloor$. The $(m+1)^2>p$ pairs $(i,j)\in\{0,\ldots,m\}^2$ collide under $i-rj\bmod p$. Their nonzero difference $(X,Y)$ has $p\mid X^2+2Y^2$ and $0<X^2+2Y^2<3p$. The norm is $p$ or $2p$. In the second case $X=2J$, yielding $p=Y^2+2J^2$. Thus in both cases $p=x^2+2y^2$ with positive integers $x,y$; zero coordinates are excluded by primality.

Set

\[
U=pa+2xyb,\quad V=pa-2xyb,\quad W=(x^2-2y^2)b.
\]

Then $U^2+V^2+W^2=dp^2$ and $U^2-V^2=8paxyb>0$. For nine core values the remaining collisions are excluded by complete small modular certificates:

| $d$ | $a$ | $b$ | modulus $q$ |
|---:|---:|---:|---:|
|19|3|1|7|
|43|3|5|5|
|51|5|1|5|
|67|3|7|7|
|123|7|5|5|
|163|9|1|11|
|187|9|5|5|
|267|11|5|5|
|627|17|7|7|

In each row, a collision $U^2=W^2$ or $V^2=W^2\pmod q$ forces $x=y=0\pmod q$, so $q^2\mid p$, impossible. For $d=3$, the collision equations reduce to a factorization forcing $p=3$. For $d=11$, reduction modulo 3 forces $3\mid p$, hence $p=3$. The only exceptional pairs are exactly those in (PL).

### L2. Nonsplit primes: a four-square rotation

If $-2$ has no root modulo $p$, choose $p=w^2+x^2+y^2+z^2$ by the four-square theorem. Integer quaternion conjugation gives the matrix

\[
M=\begin{pmatrix}
w^2+x^2-y^2-z^2&2(xy-wz)&2(xz+wy)\\
2(xy+wz)&w^2-x^2+y^2-z^2&2(yz-wx)\\
2(xz-wy)&2(yz+wx)&w^2-x^2-y^2+z^2
\end{pmatrix},
\]

with $\|Mv\|^2=p^2\|v\|^2$. A nonzero isotropic vector modulo $p$ cannot have equal squared coordinates: such an equality would produce a root of −2, unless all its coordinates vanished.

Apply $M$ to the signed permutations of the primitive vector $(a,a,b)$. If every resulting triple had a collision, all its reductions would be zero. Since $(a,b)$ is primitive, some coordinate is nonzero modulo $p$; permuting it and comparing its two signs isolates every column of $M$, because 2 is invertible. Thus $M=0\pmod p$.

The three diagonal equations, together with $w^2+x^2+y^2+z^2=0\pmod p$, force $w=x=y=z=0\pmod p$. Then $p^2\mid p$, impossible. So some signed permutation has pairwise distinct squared image coordinates. Its norm is $dp^2\equiv3\pmod8$, so all coordinates are odd and nonzero. Taking absolute values and sorting produces the exact positive odd representation.

This proof keeps one norm-$p$ quaternion and one selected signed permutation throughout. No separate witnesses are combined without compatibility.

### L3. All odd multipliers

**ASSUME** $d\in C$, $f>0$ odd, $df^2$ bad. For every prime $p\mid f$, scaling shows $dp^2$ is bad. By (PL), necessarily $p=3$ and $d=3$ or 11.

If $f=1$, then $df^2=d\in C\subset E$. Otherwise $3\mid f$. If $f\ne3$, write $f=3g$, $g>1$, and take a prime divisor of $g$. The same argument forces it to be 3, so $9\mid f$. Descent would make $81d$ bad, contradicted by

\[
243=5^2+7^2+13^2,\qquad
891=1^2+7^2+29^2.
\]

Hence $f=3$, giving $df^2=27$ or 99. This proves the exact all-multiplier conclusion used at ⟨1⟩4.

## 10. Triple review, repairs, and evidence

Three independent agents reviewed complementary scopes. Their reports are retained verbatim in `reviews/`; this is not a claim that each independently checked every Lean proof body or ran a kernel.

| Track | Finding | New independent evidence |
|---|---|---|
| Structural mathematics | Direct lifting sound; H1 counting sound conditional on (G); exact target assembly correct | 220 split norm/core tests; 3,564 nonsplit quaternion/core tests; 303 squarefree discriminants; 601 boundary forms; 269 binary-root images; 1,564 interior forms; complete exceptions below628 |
| Analysis and density | Strip, density, real Abel, and 128 cutoff constants consistent; missing $L(1)>0$ dependency identified and repaired by endpoint2 | Exact rational constant and endpoint checks, including 108 endpoint cases and adverse controls |
| Lean and computation | Exact finite coverage and literal targets align; two tactic-normalization defects found; all sources still uncompiled | Seven supplied replay/generation/audit commands; independent inverse-CRT certificate check; full source declaration inventory |

### Source repair

In `PrimeLift.mod_collision` and `special11`, `by_contra! h` on a conjunction of inequalities was followed by `rcases h with h | h`. The inspected Mathlib push-neg default normalizes that negation to an implication, not the required disjunction. The separate candidate uses an explicit negated hypothesis and derives the equality disjunction with `tauto`. The narrow diff received independent source review. The theorem statements and mathematical argument are unchanged; no compilation is claimed.

### Integrity

All three received archive hashes match the supplied records. The historical H2 Markdown file still differs from its embedded manifest: actual `5d2607ca3c962b42eeab36c3d8ec2edde4e8dd21a7577df0c2fdd8f6aa8e25c3`, embedded expected `ef74d8e0e236d2c2c8c48f53c9146ca1f379d229d98091496cbad4c074365870`. This is retained as an intake mismatch, not silently repaired. H2's Lean and executable verifier identities match that archive's manifest. The newer two packages have no manifest mismatch.

### Lean assurance

The six supplied source files contain 412 source declarations, including 328 theorem/lemma bodies. `reviews/compute/LEAN_DECLARATIONS.md` and `lean_inventory.json` list their complete source-level headers, section variables, files, lines, and hashes. This inventory is not elaborated type inspection. The new `candidate/SignTransfer.lean` adds two general IVT lemmas, recorded separately in `reviews/compute/SIGN_TRANSFER_DECLARATIONS.md`; both are uncompiled and neither supplies a concrete L-function premise. No `lean`, `lake`, or Modal runner was available to this review. The exact OMA formal-conjectures/Mathlib pin could not be recovered through the oversized catalog response; no substitute pin is asserted.

## 11. Exact remaining obligations

| ID | Required result | Status |
|---|---|---|
| G | Squarefree $24h(d)\le r_3(d)$ for the actual finite form count | Classical supplier identified; Lean implementation/bridge open |
| S | Orbit count, root-pair injection, CRT count, boundary saturation, reciprocity and obstruction assembly | Mathematical derivation reviewed; local source bodies exist; Lean assembly open |
| D | Finite root roster injection and local root/divisor identity into actual $A_d$ and $h(d)$ | Mathematical derivation reviewed; formal source bridges open |
| A | Character partial-sum bound; concrete hyperbola identity/error; ordered Abel product, integral transformations, comparison | Mathematical derivation reviewed; concrete Lean suppliers open |
| SIG | Nonnegativity at $31/32$ for the actual candidate characters | No admissible proof supplied |
| ZF-bridge | Alternative sign route: actual character construction, Abel/Mathlib L equality, continuity, endpoint2, permitted interval nonvanishing | Endpoint correction derived; external theorem identified; admissible nonvanishing source open |
| C | Kernel-check H3's actual masks, all finite blocks, forward coverage and exact consumer | Exact Python certificate checks pass; Lean/axiom/replay gates not run |
| L | Kernel-check the repaired direct lifting source and exact target assembly | Paper proof reviewed; Lean candidate uncompiled |
| JOIN128 | Connect the finite-density and eta modules to the exact H2 type and then to the squarefree assembly | New concrete source join open; earlier 112-constant receipts do not cover it |
| OMA | Exact original type, permitted imports, no target shadowing, allowed transitive axioms, pinned checker result | Not run; no `OMA.solution` claimed |

The dependency map is complete as an account of the current route. The proof of the original theorem is not complete until these suppliers and formal gates are discharged. No amount of repackaging, a conditional theorem, or additional finite testing removes (SIG).
