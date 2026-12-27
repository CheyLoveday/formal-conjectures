# Independent audit of `strict.md`, Sections 4–5

Scope: source-first reproduction of (11), (12), the six repetitions, and interpolation. This file was drafted before reading `REPORT.md`, `audit.md`, or `gap.md`. Line citations are to the pinned `sources/strict.md`.

## External inputs (not re-proved in this direction)

- **E1 (extremality, lines 39–50).** An extremal sequence has $|G|=M^{h+o(1)}$ and, uniformly for $t\notin F$, $\operatorname{ht}(t)\le T$, $|P_t(G)|\le M^{1+o(1)}$; $T\to\infty$ and $|F|$ is bounded.
- **E2 (Section 2 saturation, lines 125, 139–157).** $h=\alpha>1$, $a=2h-2$, $b=a/h$, and $x_u=1+o(1)$. For the maximizing chain, $A$ is uniform on $G$ (lines 54–55), and (7) gives $H(A\mid Y)=a+o(1)$, $H(P_u(A)\mid Y)=1+o(1)$, and $H(P_r(A)\mid Y)\le b+o(1)$ uniformly for $r\notin F\cup\{s,u\}$ up to a smaller height bound $T'$. Entropies are normalized by $\log M$.
- **E3 (Section 3 conclusion, lines 214–235).** Statement (10) applies to every extremal sequence and every parameter small relative to its height bound, including an exceptional parameter: after passing to a subsequence, a full-exponent subgraph $E'$ has $|\sum_{j=0}^4w^jP_w(E')|\le N^{h+o(1)}$ at the input scale $N$.
- **E4 (Section 2 endpoint, lines 116–125).** The contradiction hypothesis forces $h=\alpha$. The comparison $\alpha<12/7$ is checked independently in R5.4.

These are dependencies, not independent confirmations of Sections 1–3.

## Reproduction of Section 4

### R4.1: the smaller height bound has the required two properties (lines 249–250)

Put $L=\log T$ and $k=\log\operatorname{ht}(u)$, and choose $\log T'=\sqrt{(1+k)L}$. Availability gives $k=o(L)$. Hence $\log T'=o(L)$, $T'\to\infty$, and
$$k/\log T'=\sqrt{k^2/((1+k)L)}\to0$$
(by separately considering bounded and unbounded $k$). Thus $\operatorname{ht}(u)=(T')^{o(1)}$, and every $r$ with $\operatorname{ht}(r)\le T'$ is small at the original height scale. This validates the use of the uniform last line of (7).

### R4.2: finite typicality can be imposed simultaneously (lines 251–266)

Fix one sequence index. There are finitely many rational $r$ of height at most $T'$. Take iid copies of $(A,Y)$. For each required variable $Z\in\{A,P_u(A),P_r(A)\}$, the conditional information is
$$I_{Z|Y}=-\log_M\Pr(Z=z\mid Y=y).$$
It is a finite-range random variable with mean $H(Z\mid Y)$. Include also $I_{P_u(A)}=-\log_M\Pr(P_u(A)=x)$, whose mean is $x_u=1+o(1)$.

For a word of length $m$, $-\log_{B_0}p(\text{word})=m^{-1}\sum_{i=1}^m I_i$, where $B_0=M^m$. For any fixed positive tolerance at this index, the weak law for finite-range iid variables makes the intersection of all typicality events have probability at least $3/4$ for $m$ sufficiently large. Choosing the tolerance to tend to zero with the sequence index gives uniform $o(1)$ errors. No uniform-in-$m$ theorem or common variance bound is needed because $m$ is chosen after fixing the index and its finite requirement list.

Since unconditional success probability is at least $3/4$, some $Y$-word $\mathbf y$ has conditional success probability at least $1/2$ (indeed at least $3/4$). Fix it and let $E$ be its successful $A$-words.

### R4.3: size of $E$ (first line of (12))

Every successful word has conditional probability $B_0^{-a+o(1)}$, uniformly. The total conditional success mass is between $1/2$ and $1$. Summing over the successful words therefore gives $|E|=B_0^{a+o(1)}$.

### R4.4: projection bounds (second line of (12))

For each indicated $r$, every image occurring in $E$ has conditional $P_r(A^m)$-probability at least $B_0^{-b+o(1)}$, because its conditional information is typical and its mean is at most $b+o(1)$. These image events partition the successful event, so their total conditional mass is at least $1/2$. Consequently $|P_r(E)|\le B_0^{b+o(1)}$, uniformly.

### R4.5: conditional $P_u$-fibers (third line of (12))

For $x\in P_u(E)$, each successful $A$-word in the fiber has conditional probability $B_0^{-a+o(1)}$. Their total mass is at most the conditional mass of the image event $P_u(A^m)=x$, which is $B_0^{-1+o(1)}$ by typicality and the second line of (7). Thus the fiber has at most $B_0^{a-1+o(1)}$ words, uniformly. The image-probability estimate alone would not prove this; the ratio with the per-word estimate does.

### R4.6: full outer fibers (fourth line of (12))

Unconditional typicality gives $\Pr(P_u(A^m)=x)=B_0^{-1+o(1)}$ for every $x\in P_u(E)$, using $x_u=1+o(1)$. Since $A^m$ is uniform on the $B_0^{h+o(1)}$ lines of $G^m$, the full fiber has cardinality
$$|G^m|\Pr(P_u(A^m)=x)=B_0^{h-1+o(1)},$$
with uniform two-sided error. This proves the stated lower bound. Also, $G^m$ is itself a graph with distinct directions: equality of direction tuples would force equality in every coordinate.

### R4.7: $E$ is extremal at scale $B_0^b$

Set $N=B_0^b$ and $F_E=F\cup\{s,u\}$. R4.3 and $a=bh$ give $|E|=N^{h+o(1)}$. R4.4 gives $|P_r(E)|\le N^{1+o(1)}$ uniformly for $r\notin F_E$, $\operatorname{ht}(r)\le T'$. The new scale tends to infinity and $b>0$. Thus E1 and R4.1 make E3 applicable with $w=u$, even though $u\in F_E$.

### R4.8: the two bounds on $U=P_u(E')$ (lines 268–273)

E3 supplies $E'\subset E$ with $|E'|=B_0^{a+o(1)}$ and $|\sum_{j=0}^4u^jU|\le B_0^{a+o(1)}$. R4.5 yields $|U|\ge |E'|/B_0^{a-1+o(1)}=B_0^{1+o(1)}$ (with the appropriate two-sided $o(1)$ interpretation for the lower bound). Conversely, $u$ is available for the outer sequence and $U\subset P_u(G^m)$, so outer extremality gives $|U|\le |P_u(G)|^m\le B_0^{1+o(1)}$. Raising to the index-dependent power $m$ does not magnify the normalized error: an estimate $|P_u(G)|\le M^{1+\varepsilon}$ becomes $|P_u(G)|^m\le B_0^{1+\varepsilon}$.

### R4.9: full lifting proves (11) and preserves outer extremality (line 275)

Let $\widetilde G=\{g\in G^m:P_u(g)\in U\}$. Since $U\subset P_u(E)$, R4.6 applies to every $x\in U$. Hence
$$|\widetilde G|\ge |U|B_0^{h-1+o(1)}\ge B_0^{h+o(1)},$$
while trivially $|\widetilde G|\le|G^m|=B_0^{h+o(1)}$. Every $x\in U$ already occurs in $E'\subset\widetilde G$, so $P_u(\widetilde G)=U$ exactly. The five-term sumset therefore has size at most $B_0^{a+o(1)}$.

For any $t\notin F$ with $\operatorname{ht}(t)\le T$, restriction and outer extremality give $|P_t(\widetilde G)|\le|P_t(G)|^m\le B_0^{1+o(1)}$, uniformly with the same error as the outer sequence. Thus $\widetilde G$ is extremal at scale $B_0$, height bound $T$, and exceptions $F$. This completes (11), conditional only on E1–E4.

## Reproduction of Section 5

### R5.1: six iterations retain all previous bounds (lines 279–284)

Induct on six applications of R4.9. Before application $i$, add the at most five previously selected moving parameters to the exceptional set; its cardinality remains bounded. The new available $t_i$ is distinct from all of them. Each application passes to a subsequence, a Cartesian power, and a restriction, and returns an extremal sequence with the current height bound and exceptions.

A bound $|S_t|\le N^{a+\varepsilon}$ persists under a Cartesian power of exponent $\ell$ because the coordinatewise sumset is exactly $S_t^\ell$ and the new scale is $N^\ell$: $|S_t|^\ell\le(N^\ell)^{a+\varepsilon}$. It persists under restriction because both projections and their independent-choice sumsets can only shrink. Six is fixed, so the errors remain $o(1)$. No assertion that the old parameters remain available is used.

### R5.2: evaluation image (lines 286–291)

For $(g_0,\dots,g_4)\in G^5$, define $f(z)=\sum_{j=0}^4z^j(a_j+zd_j)$, a polynomial of degree at most five with coefficients in the ambient rational vector space. At each distinct $t_i$,
$$f(t_i)=\sum_{j=0}^4t_i^jP_{t_i}(g_j)\in S_i:=\sum_{j=0}^4t_i^jP_{t_i}(G).$$
The six sums use independent choices, exactly as required here.

### R5.3: the evaluation map is injective (lines 292–293)

Six evaluations at distinct field elements determine a degree-at-most-five polynomial: the difference of two candidates has six roots, hence is zero (apply this to a nonzero scalar coordinate in the vector-valued case). Equivalently, the Vandermonde matrix is invertible. The degree-five coefficient of $f$ is $d_4$. Direction uniqueness in $G$ then determines the whole line $g_4=(a_4,d_4)$, not merely its direction. Subtract $z^4(a_4+zd_4)$. The new degree-four coefficient is $d_3$, so direction uniqueness determines $g_3$; repeat downwards through $g_0$. Hence the evaluation map on $G^5$ is injective. No distinctness of the five chosen lines is needed.

### R5.4: counting and the numerical contradiction (lines 294–298)

Injectivity and R5.2 give $|G|^5\le\prod_{i=1}^6|S_i|$. Taking normalized logarithms along the final sequence yields $5h\le6a=12h-12$, hence $h\ge12/7$. But E4 says $h=\alpha$. For an exact check of the remaining comparison, $p(12/7)=62/343>0$ for $p(x)=x^3-4x+2$, and $p'(x)>0$ for $x\ge12/7$; therefore the largest real root is below $12/7$. Thus $h=\alpha<12/7$, a contradiction to the assumption $h\ge\alpha$. This proves $h<\alpha$. A witness for any fixed $\beta\in(h,\alpha)$ then gives the qualitative theorem (up to the constant-normalization already described at lines 28 and 48).

## Issues and status

- **I4.1 — severity: editorial only; no mathematical gap.** Evidence: at line 266, the phrases “giving the third line” and the projection-count argument omit the mass-partition and probability-ratio calculations. R4.4–R4.5 supply them exactly from the stated typicality events; there is no missing hypothesis.
- **I4.2 — severity: unresolved external dependency, not a defect in Sections 4–5.** Evidence: lines 125–157 and 214–235 are used as E2–E3 but are outside this direction's independent proof. In particular, applicability and uniformity of (10) on the newly constructed $E$ are load-bearing and belong to the Section 3 audit. Sections 4–5 themselves introduce no additional exceptional-parameter or uniformity requirement beyond E3.
- **I4.3 — severity: none; adversarial checks passed.** No cardinality obstruction, direction-collision, exceptional-parameter collision, or error-magnification failure was found in (11)–(12), the six iterations, or interpolation. The decisive checks are R4.4–R4.9 and R5.1–R5.4.

**Current conclusion:** conditional on E1–E4, the Section 4–5 dependency chain is complete. This is a bounded partial audit, not yet an independent certification of the whole theorem.
