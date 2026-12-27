# Uniformity across heights: an exact invariant, a uniformization criterion, and a two-slope graph control

## Status

This direction did **not** prove repair (A) or (B), and did not produce a counterexample to Davis's full three-line-chain hypotheses. It gives two self-contained uniformity deductions and an independently checked local graph control. (The local control parallels the one obtained independently in direction d4; it is corroboration here, not this direction's primary claim.)

1. A cross-slope collision identity holds for every probability law on a graph. Its asymptotic form bounds the number of **small** conditional projections. It has the wrong polarity to prove an upper bound such as (A), and its retained-height total can be made arbitrarily small under the actual tensor-power quantifier order.
2. An averaged bound can be upgraded to a uniform bound on a slow-growing height family only with an explicit \(N\varepsilon\) budget and control of below-target compensation. An \(o(1)\) average error by itself permits unboundedly many moving bad slopes. This last averaging statement is illustrated by a **scalar** control, not claimed as a graph realization.
3. A finite **graph/distribution realization** at \(h=5/3\) satisfies the algebraic relation \(Y=P_0(A)+d(C)\), all of source (6), and the exact two-slope fiber values
   \[
   H(A\mid Y)=a=4/3,\qquad H(P_0(A)\mid Y)=1,\qquad H(P_1(A)\mid Y)=b=5/6.
   \]
   The proposed repair would require \(H(P_1(A)\mid Y)\le a/h=4/5\). Thus source's cap is sharp in this restricted model, even after imposing (6). The model deliberately does **not** retain the all-height cap (3), the maximizing three-line chain, or \(q=2\); it is not a counterexample to the source theorem or to (A) under all source premises.

The exact missing bridge for this direction is therefore: use the full chain/all-height structure either to rule out a second oversized available slope in such models, or to prove a two-sided height-integrated estimate with the quantitative budget in Section 3. The collision identity alone cannot supply that bridge.

## 1. What uniformity remains to be proved

In the saturated below-cubic branch, write
\[
a=2h-2,\qquad b=1+\frac1{h-1}-h,\qquad \tau=\frac ah.
\]
At \(h=5/3\),
\[
a=\frac43,\qquad b=\frac56,\qquad \tau=\frac45,\qquad b-\tau=\frac1{30},
\]
and \(F(5/3)=-1/27\), so this is below the cubic endpoint.

The last line of source (7) is already uniform on a slower-growing height range: a worst-parameter subsequence is used in the source. Consequently, replacing individual bounds by uniform bounds is not itself the missing step. The required strengthening is the numerical improvement from \(b\) to \(\tau\), simultaneously for every available \(r\notin F\cup\{s,u\}\).

There is also no general continuity argument across an excluded slope. In particular, the source has \(H(P_u(A)\mid Y)=1\), whereas \(\tau<1\); this is why \(u\) must remain exceptional. The construction below realizes an additional jump, from \(1\) at slope \(0\) to \(5/6\) at slope \(1\).

## 2. An exact cross-slope collision invariant

Let \(\nu\) be any probability law on a finite graph \(G\) with distinct directions, and let \(A,A'\) be independent with law \(\nu\). For a finite set \(R\) of distinct parameters define
\[
\Delta=\Pr(A=A')=\sum_g\nu(g)^2,\qquad
C_r=\Pr(P_r(A)=P_r(A')).
\]
Then
\[
\boxed{\quad\sum_{r\in R}(C_r-\Delta)
 =\Pr\bigl(A\ne A'\text{ and }\exists r\in R:
 P_r(A)=P_r(A')\bigr)\le1.\quad}\tag{C}
\]
Indeed, if \(g\ne g'\), their directions differ. Equality at two distinct parameters \(r,r'\) would give
\[
(r-r')(d(g)-d(g'))=0,
\]
hence \(g=g'\), a contradiction. Thus each off-diagonal ordered pair belongs to at most one of the collision events. Diagonal pairs contribute exactly \(\Delta\) to every \(C_r\), and cancel in \(C_r-\Delta\). This proves both the identity and the bound. Equivalently, if $\Theta(A,A')$ is the unique meeting parameter of two distinct lines, the right side is $\Pr(A\ne A',\ \Theta(A,A')\in R)$. Thus (C) controls the total law of meeting parameters, not the size of individual atoms.

### Reverse-fiber form of (A)

For $r\ne u$, the two projections $P_r(A)$ and $X=P_u(A)$ recover $A$. Hence, conditionally on $Y$,
\[
w_r:=H(A\mid P_r(A),Y)=H(X\mid P_r(A),Y),
\qquad a=p_r+w_r,
\]
where $p_r=H(P_r(A)\mid Y)$ and $a=H(A\mid Y)$. Therefore
\[
p_r\le a/h\quad\Longleftrightarrow\quad
w_r\ge(1-1/h)a.
\]
At the special slope $u$, $p_u=1$ gives $w_u=a-1$, and
\[
(a-1)-\bigl(a-a/h\bigr)=a/h-1=-(2-h)/h<0
\]
in the saturated branch. Thus the special slope has reverse fibers that are too small, and cannot be included in a uniform assertion.

For uniform finite fibers, (C) can also be written entirely in terms of reverse-fiber sizes $n_{r,z}$:
\[
\sum_{r\in R}\sum_z n_{r,z}(n_{r,z}-1)\le N(N-1),
\]
where $N$ is the fiber size. Repair (A) asks for lower bounds on these reverse fibers, whereas (C) is an upper bound on their total squared size. This is another way of seeing the polarity obstruction.

### Asymptotic form on typical conditional fibers

Suppose a typical-word construction gives, uniformly on a fixed finite parameter set,
\[
C_r=B_0^{-p_r+o(1)},\qquad \Delta=B_0^{-a+o(1)}.
\]
For fixed \(\theta<a\), (C) implies
\[
\#\{r\in R:p_r\le\theta\}\le B_0^{\theta+o(1)}.\tag{D}
\]
For every such slope, \(C_r-\Delta=B_0^{-p_r+o(1)}\), because the fixed gap \(a-\theta\) makes the diagonal term negligible. Summing those terms proves (D).

This is a genuine multiscale restriction, but it controls projections whose entropy is **at most** $\theta$. An oversized projection $p_r>\tau$ instead has
\[
C_r\le B_0^{-\tau+o(1)},
\]
so it costs less in (C), not more. In the extreme case $C_r-\Delta=0$, it costs nothing. Hence (C) cannot imply a uniform upper bound $p_r\le\tau$.

There is also a necessary counting condition for a proposed set of good slopes. If $p_r\le\tau+o(1)$ for every $r\in R$, with fixed $\tau<a$, then
\[
|R|\le B_0^{\tau+o(1)}.\tag{E}
\]
Indeed, every good slope contributes at least $B_0^{-\tau+o(1)}$ to the sum in (C). If a height family has more than $B_0^{\tau+o(1)}$ slopes, at least the excess number must violate the proposed bound. This is a lower bound on bad scales, not a route to eliminating them.

### Why the aggregate disappears under the (12) quantifier order

The order in Section 4 of the source is essential. At each outer index one first fixes the smaller height bound $T'$, hence a finite set $R$ of size $N=|R|$. Only then does one choose the Cartesian power $m$ large enough for simultaneous typicality, with $B_0=M^m$. The power may always be increased further while retaining the same finite typicality requirements. In particular, one can ensure
\[
N B_0^{-\tau}\longrightarrow0.\tag{F}
\]
After $N$ has been fixed there is no obstacle to choosing $m$ this large.

Consequently, even if every retained slope satisfied the desired bound $p_r\le\tau+o(1)$, the total lower bound on their off-diagonal collision mass would be only $N B_0^{-\tau+o(1)}=o(1)$. The right side of (C) is $1$, so no contradiction or saturation follows. Equation (E) is automatic in this quantifier order. A collision-based repair would therefore need a new single-scale Rényi--Shannon estimate, or a reversed quantifier order in which $N$ is comparable to $B_0^\tau$ while simultaneous typicality is still proved. Neither is supplied by the source.

Finally, a sufficient additional pointwise estimate would be
\[
C_r-\Delta\ge B_0^{-\tau+o(1)}
\]
on all nonexceptional slopes; under the near-uniform typicality above, that is essentially the desired projection bound itself. A new inequality involving the hidden chain variables would be needed to obtain it.

## 3. Exact average-to-uniform budget

The following elementary proposition makes the height cost explicit.

**Proposition.** Let \(p_r\in[0,1]\) for \(r\in R\), put \(N=|R|\), and fix \(\tau,\delta>0\).

* If \(p_r\ge\tau\) for every \(r\), \(N^{-1}\sum_rp_r\le\tau+\varepsilon\), and
  \(B_\delta=\{r:p_r>\tau+\delta\}\), then
  \[
  |B_\delta|\le N\varepsilon/\delta.\tag{U1}
  \]
* More generally, if \(p_r\ge\tau-\varepsilon\) for every \(r\) and
  \(N^{-1}\sum_rp_r\le\tau+\varepsilon\), then
  \[
  |B_\delta|\le \frac{2N\varepsilon}{\delta+\varepsilon}.\tag{U2}
  \]

For (U2), minimize the average by putting bad coordinates at \(\tau+\delta\) and all others at \(\tau-\varepsilon\). This yields
\[
\tau-\varepsilon+|B_\delta|(\delta+\varepsilon)/N\le\tau+\varepsilon.
\]
The first statement is the same calculation with a one-sided baseline.

Consequently, if \(N=N_n\to\infty\), \(\varepsilon_n\to0\), and \(N_n\varepsilon_n\to0\), then for each fixed \(\delta>0\) there are eventually no \(\delta\)-bad slopes. Choosing a height bound slowly enough can therefore uniformize a **two-sided** average estimate. An upper average alone is insufficient: one must also prevent below-target coordinates from compensating for bad coordinates. The conditional graph inequality (2) supplies only a lower bound on the **maximum** projection entropy, not the pointwise lower bound in (U1).

### Scalar control showing that \(o(1)\) alone is not enough

This paragraph is scalar, with no graph realization claimed. Put \(N_n=n^2\), let \(k_n=n\) coordinates equal \(1\), and let all others equal \(\tau\). Every coordinate is at least \(\tau\), while
\[
\frac1{N_n}\sum_rp_r
 =\tau+(1-\tau)\frac{k_n}{N_n}
 =\tau+O(1/n).
\]
Nevertheless \(k_n\to\infty\), and the bad slopes can move with \(n\). Here
\[
N_n\varepsilon_n=(1-\tau)k_n\to\infty,
\]
exactly violating the budget needed for (U1). Thus an \(o(1)\) average excess does not permit pruning to a bounded exceptional set.

## 4. A two-slope graph/distribution realization at \(h=5/3\)

This section constructs the control described in the status. It uses only linear algebra over \(\mathbb F_q\), with \(q=5\) in the executable control. Normalize entropies by \(\log M=6\log q\), so a linear rank \(k\) has normalized entropy \(k/6\).

### Graph and projections

Let \(V=\mathbb F_q^{10}=U\oplus V_0\oplus W\), with dimensions \(4,4,2\). For \(d=(u,v,w)\), define
\[
L_0(u,v,w)=(0,-v,w),\qquad L_t=L_0+tI.
\]
Let
\[
G=\{(L_0d,d):d\in V\},\qquad A=(L_0d,d)
\]
with \(d\) uniform on \(V\). Directions are distinct and \(P_t(A)=L_td\). Moreover
\[
|G|=q^{10}=M^{5/3}=M^h.
\]
Both \(L_0\) and \(L_1\) have rank \(6\), so
\[
|P_0(G)|=|P_1(G)|=q^6=M.
\]
The kernels of \(L_0,L_1\) are respectively \(U,V_0\), and have trivial intersection; hence \((P_0(A),P_1(A))\) determines \(A\).

### The variables \(Y,C\) and source (6)

Write \(v=(v_0,v_1,v_2,v_3)\). Define \(f:V\to V\), with values in the first two \(V_0\)-coordinates, by
\[
f(u,v,w)=(0,(u_0+v_0,u_1,0,0),0).
\]
Then \(F:=f(V)\) has dimension \(2\). Let \(N\) be independent of \(A\) and uniform on
\[
\mathcal N=U\oplus\operatorname{span}\{e_{v_2},e_{v_3}\}\oplus W,
\]
of dimension \(8\). These output summands give \(F\oplus\mathcal N=V\). Put
\[
X=P_0(A)=L_0d,\qquad Y=f(d)+N,\qquad D_C=Y-X.
\]
Define \(C=(L_0D_C,D_C)\), so \(C\) is uniform on \(G\), \(d(C)=D_C\), and \(Y=X+D_C\).

Conditional on \(X=x\), the values \(v,w\) are fixed, \(u\) remains uniform, and \(f(d)\) is a fixed shift in \(V\) plus a uniform element of \(F\). Since \(N\) is uniform on \(\mathcal N\) and \(F\oplus\mathcal N=V\), \(Y\mid X=x\) is uniform on \(V\) for every occurring \(x\). Therefore \(X,Y\) are independent, and so are \(X,D_C\), with
\[
H(X)=1,\qquad H(Y)=H(D_C)=\frac{10}{6}=h,\qquad
H(X,D_C)=\frac{16}{6}=h+1.
\]
For every \(\lambda\in\mathbb F_q\), conditioning on \(X=x\) shows that
\(D_C+\lambda X=Y+(\lambda-1)X\) is also uniform on \(V\). Hence
\[
H(D_C+\lambda X)=h
\]
for every \(\lambda\), which is the full algebraic/entropy content of source (6) in this model.

### The conditional fiber and the failed stronger cap

Given \(Y=y\), the equation \(N=y-f(d)\) has a solution in \(\mathcal N\) exactly when the \(F\)-component of \(y\) equals \(f(d)\); then \(N\) is determined. Thus \(A\mid Y=y\) is uniform on an affine translate of \(\ker f\). Since
\[
\ker f=\{(u,v,w):u_1=0,\ u_0+v_0=0\}
\]
has dimension \(8\),
\[
H(A\mid Y)=\frac86=\frac43=a,\qquad
H(A,Y)=H(A)+H(N)=\frac{18}{6}=3h-2.
\]
Conditional projection entropies are ranks on \(\ker f\). Now
\[
\dim(U\cap\ker f)=2,\qquad \dim(V_0\cap\ker f)=3.
\]
It follows that
\[
H(P_0(A)\mid Y)=\frac{8-2}{6}=1,
\]
whereas
\[
\boxed{\quad H(P_1(A)\mid Y)=\frac{8-3}{6}=\frac56=b
\ >\ \frac45=\frac ah.\quad}
\]
So the original cap is attained exactly, and repair (A) fails in this restricted graph/distribution model.

### Precisely which source hypotheses are not retained

The model retains a uniform random line on a genuine graph, the two global caps at \(0,1\), the relation \(Y=P_0(A)+d(C)\) with \(C\) uniform on the same graph, all of (6), and the displayed two-slope conditional entropy values. It does **not** retain:

* the all-height projection cap (3) or its uniform smaller-height version;
* the variables \(B\), the maximizing triple, \(q=2\), or \(x_s=x_v=1\);
* the assertion that slope \(1\) is outside the chain's exceptional set \(\{s,u\}\);
* rational-height quantifiers, subsequences, or Cartesian-power lifting.

Indeed, over \(\mathbb F_5\), the global ranks of \(L_t\) at \(t=2,3,4\) are \(10,10,8\), all greater than the cap rank \(6\). The conditional ranks at those slopes are \(8,8,6\). These failures are explicit, not hidden in an asymptotic error.

Accordingly, this is a counterexample only to the implication
“(6) and the two-slope fiber identities \(\Rightarrow\) the stronger bound at slope \(1\).”
It is not a matched counterexample to the complete Davis setup. It does prove that a successful derivation of (A) must use additional chain or all-height information, rather than only (6), scalar cut algebra, and the displayed conditional entropies.

## 5. Runnable controls and first remaining obligation

From this member directory:

```bash
python3 fiber_construction.py
python3 collision_average.py
```

`fiber_construction.py` uses explicit GF(5) row reduction to check all ranks, kernels, projection caps, and rational exponent identities. `collision_average.py` checks (C) exactly for a nonuniform law on a nonlinear graph and prints the scalar averaging controls. Their combined output is in `controls.out` (and the separate `.out` files are also retained).

**First remaining obligation.** Either construct a full growing-height extremal sequence and maximizing three-line chain containing an available oversized slope as above, or prove a new joint-chain inequality that excludes it. For the averaging route specifically, the obligation is a two-sided integrated projection estimate with \(N_n\varepsilon_n\to0\), or an equivalent bound on below-target compensation. Neither the collision identity nor an \(o(1)\) one-sided average supplies it.

No stronger finite graph exponent, family \(\beta_j\to1\), or solution of Green 37 is claimed.
