# The one-witness entropy relaxation does not imply projection balancing

**Direction d4 / member m1.**  This is a falsification of a proposed entropy-only route to repair (A), not a counterexample to Davis's theorem and not a claim that (A) is false under all the source hypotheses.  The counterexample is a genuine finite-field graph/distribution realization, not merely a scalar feasible point.

## 1. Exact result

Take the independently hypothesized saturated scalar values at

\[
 h=\frac53,\qquad q=2,\qquad x_s=x_u=x_v=1,\qquad y=h.
\]

Then

\[
 a=2h-2=\frac43,\qquad b=1+\frac1{h-1}-h=\frac56,
 \qquad \frac ah=\frac45,
\]
\[
 F(h)=-\frac1{27},\qquad hb-a=\frac1{18},
 \qquad b-\frac ah=\frac1{30}.
\]

Consider the following one-witness relaxation.  A uniform random line \(A\) is supported on a graph with distinct directions, \(Y\) is a finite random variable, and the normalized entropies satisfy

\[
 H(A)=H(Y)=h,\qquad H(A,Y)=3h-2,
\]
\[
 H(P_0(A)),H(P_1(A))\le1,\qquad
 H(P_0(A)\mid Y)=1,\qquad H(P_1(A)\mid Y)\le b.
\]

Here \(0\) plays the role of the special parameter \(u\), and \(1\) is the one available parameter used in the relaxation.  Include the conditional graph inequality at the endpoint (which is stronger than requiring it only for \(\gamma>h\)):

\[
 H(A\mid Y)\le h\,H(P_1(A)\mid Y). \tag{C}
\]

Optionally, also require all the local entropy identities supplied by source (6), in the form stated in §4 below.

**Sharp conclusion.**  The maximum of \(H(P_1(A)\mid Y)\) in this relaxation is \(b=5/6\).  In particular, the relaxation cannot prove repair (A), which asks for the upper bound \(a/h=4/5\).  The upper bound is assumed in the relaxation; the construction below attains it.  Thus the gap \(1/30\) is realized by an exact graph/distribution law.

Since (C) gives the opposing lower bound \(H(P_1(A)\mid Y)\ge a/h\), adding (A) to this relaxation would force equality in (C).  This is another way of seeing that (A) is precisely a projection-balancing/extremality assertion, not a formal consequence of the displayed entropy estimates.

## 2. A linear graph and its conditional subspace

Let \(\mathbb F\) be a finite field with more than two elements and write \(p=|\mathbb F|\).  All entropies below are normalized by \(6\log p\); equivalently, the outer scale is \(M=p^6\).  Put \(V=\mathbb F^{10}\) and decompose it as

\[
 V=E_0\oplus E_1\oplus R,\qquad
 \dim E_0=4,\quad \dim E_1=4,\quad \dim R=2.
\]

Choose \(\zeta\in\mathbb F\setminus\{0,-1\}\), and define the linear map \(L\) by

\[
 L|_{E_0}=0,\qquad L|_{E_1}=-I,\qquad L|_R=\zeta I.
\]

Consequently

\[
 \ker L=E_0,\qquad \ker(L+I)=E_1,\qquad
 \operatorname{rank}L=\operatorname{rank}(L+I)=6.
\]

Let

\[
 G=\{(Ld,d):d\in V\},
\]

where the first coordinate is the intercept and the second the direction.  Directions are distinct, \(A\) is uniform on \(G\), and

\[
 |G|=p^{10}=M^{5/3},\qquad
 |P_0(G)|=|P_1(G)|=p^6=M.
\]

This uses only the two parameters \(0,1\); the other projections are intentionally not asserted to be small.

Choose decompositions

\[
 E_0=E_0'\oplus\mathbb F e_0\oplus E_0'',\qquad
 \dim E_0'=2,\quad \dim E_0''=1,
\]
\[
 E_1=E_1'\oplus\mathbb F e_1,\qquad \dim E_1'=3,
\]

and define the eight-dimensional subspace

\[
 K=E_0'\oplus E_1'\oplus R\oplus\mathbb F(e_0+e_1).
\]

The last summand prevents any additional vectors in either kernel:

\[
 K\cap E_0=E_0',\qquad K\cap E_1=E_1'. \tag{K}
\]

Indeed, a member of \(K\) lying in \(E_0\) must have zero \(E_1\)-component.  The coefficient of \(e_0+e_1\) and its \(E_1'\)-component therefore vanish, and then its \(R\)-component vanishes as well; the argument in \(E_1\) is identical.  Hence

\[
 \dim K=8,\qquad \operatorname{rank}(L|_K)=6,
 \qquad \operatorname{rank}((L+I)|_K)=5. \tag{R}
\]

Also \(LK=LV\), since both have dimension six and \(LK\subset LV\).

## 3. The joint law \((A,Y)\)

Let \(W=V\) be the \(Y\)-space, choose an eight-dimensional subspace \(W_0<W\), and choose a linear isomorphism

\[
 \phi:V/K\longrightarrow W/W_0.
\]

Both quotient spaces have dimension two.  Define

\[
 J=\{(d,y)\in V\times W:\phi(d+K)=y+W_0\}.
\]

The definition uses the quotient by the linear subspace \(K\), not merely the finite set \(K\).  Uniformity of \((d,y)\) on \(J\) has the following consequences.

* For each fixed \(d\), the possible \(y\) form one \(W_0\)-coset.  Thus \(d\) is uniform on \(V\).
* For each fixed \(y\), the possible \(d\) form one \(K\)-coset.  Thus \(y\) is uniform on \(W\).
* \(|J|=p^{8+8+2}=p^{18}\).

Identify \(d\) with the line \(A=(Ld,d)\).  The entropy table is exact:

\[
 H(A)=\frac{10}{6}=\frac53,\quad
 H(Y)=\frac{10}{6}=\frac53,\quad
 H(A,Y)=\frac{18}{6}=3,
\]
\[
 H(A\mid Y)=\frac86=\frac43=a.
\]

On every \(Y\)-fiber, (R) gives

\[
 H(P_0(A)\mid Y)=\frac66=1,\qquad
 H(P_1(A)\mid Y)=\frac56=b.
\]

Every conditional fiber \(E_y\) is therefore an actual graph of size \(p^8=M^{4/3}\), with distinct directions, and

\[
 |P_0(E_y)|=p^6=M,\qquad |P_1(E_y)|=p^5=M^{5/6}.
\]

Finally, (C) holds with strict slack:

\[
 H(A\mid Y)=\frac43<
 \frac53\cdot\frac56=\frac{25}{18}.
\]

This completes the sharpness assertion in §1.

## 4. The model also realizes source (6)

Put \(X=P_0(A)\).  Conditionally on \(Y=y\), \(X\) is uniform on a translate of \(LK\).  Since \(LK=LV\) and \(X\) already takes values in \(LV\), this conditional law is uniform on \(LV\) for every \(y\).  Its marginal law is also uniform on \(LV\).  Hence \(X\) and \(Y\) are independent.

Define

\[
 \Lambda=Y-X,\qquad C=(L\Lambda,\Lambda).
\]

The map \((X,Y)\mapsto(X,\Lambda)\) is bijective, so \(X\) and \(\Lambda\) are independent, \(\Lambda\) is uniform on \(W\), and \(C\) is uniform on the original graph \(G\).  Moreover

\[
 d(C)=\Lambda,\qquad Y=P_0(A)+d(C),
\]
\[
 H(d(C),X)=\frac{10+6}{6}=h+1,
\]
\[
 H(d(C)+\lambda X)=\frac{10}{6}=h
 \quad\text{for every }\lambda\in\mathbb F.
\]

The last statement holds because, after fixing \(X\), \(\Lambda\) remains uniform on \(W\).  Also \((A,C)\) and \((A,Y)\) determine one another, so

\[
 H(A,C)=H(A,Y)=3=3h-2.
\]

Thus adding the dense-relation entropy input (6), and even the displayed \((A,C)\) entropy, does not repair the entropy-only argument.

## 5. Quantitative meaning at the two inner scales

At the source scale \(N=M^b=M^{5/6}\), every \(E_y\) has projection cap \(N\) at parameter \(1\), but its size is

\[
 |E_y|=M^{4/3}=N^{(4/3)/(5/6)}=N^{8/5},
\]

and \(8/5<h=5/3\).  It is exactly subextremal.

At the requested sharper scale \(N_0=M^{a/h}=M^{4/5}\), its size has extremal exponent \(h\), but

\[
 |P_1(E_y)|=M^{5/6}=N_0^{25/24}.
\]

So the required projection cap fails by the fixed exponent \(1/24\) above the inner scale.  This is the exact distributional realization of the scalar gap \(b-a/h=1/30\).

## 6. Scope and the first remaining obligation

This construction satisfies every entropy inequality, including all unconditional Shearer/Han consequences and copy-lemma inequalities, for the variables in the stated one-witness relaxation.  Therefore no such inequality can derive (A) from that relaxation alone.  A proof must import additional algebraic or joint-law information.

The model deliberately does **not** match all of Davis's premises:

1. It is a finite-field, two-projection model, not a rational extremal sequence with the growing-height, all-available-\(r\) uniform cap in source (3)/(7).
2. It does not construct \(B\), the two meeting parameters, or the maximizing-moving-triple law from Section 2.  Accordingly it does not claim the global supremum property \(q=2\); it only realizes the saturated scalar entropies and the local identities listed above.
3. The two-projection restriction is intrinsic to this linear model.  If a third parameter \(t\notin\{0,1\}\) also had projection size at most \(p^6\), then \(\ker(L+tI)\) would have dimension at least four.  Eigenspaces for the three distinct eigenvalues \(0,-1,-t\) are direct, forcing dimension at least \(12>10\).

**First remaining obligation.**  Derive from the full \(B\)-chain/maximizing law or from the growing-height uniform family an extra constraint that excludes this conditional profile (in particular \(H(P_1(A)\mid Y)=5/6\)), and transport that constraint back to the rational graph setting.  Until that is done, the direct one-witness conditional/copy-lemma entropy route to (A) is blocked.  No stronger finite graph exponent, family \(\beta_j\to1\), or solution of Green 37 is claimed.

## 7. Runnable exact control

`entropy_lp_controls.py` checks the scalar identities and enumerates the characteristic-two analogue of the entire construction: \(2^{18}\) joint points, all \(2^{10}\) outer directions, all \(2^{10}\) conditional fibers, both projection maps, and the independence used for (6).  A two-dimensional residual block with both \(R\) and \(R+I\) invertible replaces the scalar \(\zeta\), which does not exist in \(\mathbb F_2\).

```text
$ python3 entropy_lp_controls.py
scalar identities: PASS
linear ranks: PASS
joint law: PASS
all conditional fibers: PASS
dense-relation law (6) at p=2: PASS
normalized entropy identities: PASS
LOCAL MODEL ONLY: no growing-height/all-available-r or full B-chain claim
```

The complete output is in `controls.out`.  The finite computation is a control; the subspace and entropy calculations above are the exact general proof for every finite field with more than two elements.
