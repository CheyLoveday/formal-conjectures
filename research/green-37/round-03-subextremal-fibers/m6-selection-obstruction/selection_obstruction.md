# A uniform graph/distribution obstruction to extremal-piece selection

## Status and precise scope

This is a **conditional graph and distribution realization of the entropy/lifting interface**, not a realization of Davis's three-line chain. It shows that the proposed repair

> decompose a subextremal conditional family into extremal pieces, apply (10) to those pieces, and lift their union

cannot be proved from the projection entropies, the cardinality conditions in (12), and their available-height uniformity alone. A positive-power number of pieces is forced, and the resulting union count loses the interpolation margin.

The construction uses only the following inputs:

1. the accepted extremal-sequence and conditional-entropy machinery in Sections 1--2 of `strict.md`;
2. the test value \(h=8/5\), and an available parameter \(u\) with \(x_u=1+o(1)\), as in the independently restored saturated branch discussed in `below_cubic.md`;
3. the accepted typicality step in Cartesian powers.

It does **not** construct \(B,C\) with the source's algebraic identity \(Y=P_u(A)+d(C)\), the recovery maps, or the maximizing property of \(q\). Those are the named source premises violated by this counterexample. Consequently it is not a counterexample to Davis's theorem, and it does not prove that (A) fails for the source's actual chain fibers. It does prove that any selection-based derivation of (A) or of an extremal-piece structure theorem must use those geometric premises, rather than just the retained entropy and cardinality interface.

All logarithms below are normalized by \(\log N\). Errors are \(o(1)\) along the constructed subsequences and are uniform over all displayed parameters and fibers.

## 1. The explicit below-cubic test case

Put

\[
 h=\frac85,\qquad a=2h-2=\frac65,\qquad
 b=1+\frac1{h-1}-h=\frac{16}{15}.
\]

Then

\[
 F(h)=h^3-4h+2=-\frac{38}{125}<0,\qquad
 \frac ah=\frac34,\qquad b-\frac ah=\frac{19}{60}.
\]

Also \(1<b\). Thus a graph with all nonexceptional projections of size at most \(N^{1+o(1)}\) has a **stronger** projection cap than the cap \(N^{b+o(1)}\) in (12), while the desired new scale would require the cap \(N^{3/4+o(1)}\).

The value \(a-1=1/5\) is positive. This is convenient for the uniform probabilistic estimate below.

## 2. A typical outer graph with a complete projection profile

Start with an extremal sequence \(G\) at scale \(M\), as in (3), and a choice of available \(u\) with \(H(P_u(B))=1+o(1)\), where \(B\) is uniform on \(G\). The parameter may move with the sequence index; the construction is indexwise.

Choose \(T'\to\infty\) with the same smaller-height role as in (7). At each index there are only finitely many rational parameters of height at most \(T'\). For each such \(r\), write \(x_r=H(P_r(B))\) for its current normalized entropy; no limit is needed for moving \(r\). Pass to subsequences only when a fixed \(r\) is used later.

Take \(m\) independent copies of \(G\), with \(m\) allowed to depend on the index. Impose information typicality for \(P_u\) and for every \(P_r\), \(\mathrm{ht}(r)\le T'\), exactly as in the accepted proof of (12). Taking \(m\) sufficiently large gives a full-exponent graph \(G_0\subset G^m\), at a scale renamed \(N=M^m\), such that

\[
 |G_0|=N^{h+o(1)},
\]

and, uniformly for all the indicated parameters,

\[
 |P_r(G_0)|=N^{x_r+o(1)},\qquad
 |\{g\in G_0:P_r(g)=z\}|=N^{h-x_r+o(1)}
\]

for every occurring image \(z\). For \(u\), the displayed fiber exponent is \(h-1\). The information variables have finite variance at each fixed index, so the finite collection of weak-law requirements can be satisfied simultaneously by taking \(m\) large enough. Full exponent follows because the retained word probability is at least a constant.

Finally, prune every \(P_u\)-fiber of \(G_0\) to a common integer size

\[
 n=N^{h-1+o(1)},
\]

for example by taking \(n\) to be the minimum fiber size and retaining arbitrary subsets. Call the resulting graph \(G_*\), and put \(X=P_u(G_*)\). Then

\[
 |X|=N^{1+o(1)},\qquad |G_*|=|X|n=N^{h+o(1)},
\]

every \(P_u\)-fiber of \(G_*\) has exactly \(n\) lines, and the upper bounds

\[
 |P_r(G_*)|\le N^{x_r+o(1)},\qquad
 |\{g\in G_*:P_r(g)=z\}|\le N^{h-x_r+o(1)}
\tag{1}
\]

hold uniformly for \(\mathrm{ht}(r)\le T'\). All original projection upper bounds are inherited by restriction.

## 3. Cyclic biregular sampling

This deterministic/probabilistic device is the heart of the construction. It gives overlapping conditional fibers while keeping \(A\) exactly uniform on \(G_*\).

Choose integers

\[
 k=N^{a-1+o(1)},\qquad Q=N^{1+o(1)},\qquad R=Qn.
\]

Since \(a<h\), eventually \(k<n\). For each \(x\in X\), label the \(n\) lines in its \(P_u\)-fiber by \(\mathbb Z_n\), and choose independently and uniformly a \(k\)-subset \(\Theta_x\subset\mathbb Z_n\). For \(y\in\mathbb Z_R\), define

\[
 E_y=\bigcup_{x\in X}
 \{g_{x,j}: j-y\pmod n\in\Theta_x\},
\tag{2}
\]

where \(g_{x,j}\) is the line labelled \(j\) over \(x\). This is well defined because \(n\mid R\).

Now choose \(Y\) uniformly on \(\mathbb Z_R\), and choose \(A\) uniformly from \(E_Y\).

### 3.1 Exact degree and entropy identities

Each row \(E_y\) has exactly \(k\) lines over every \(x\), so

\[
 |E_y|=|X|k=N^{a+o(1)},\qquad H(A\mid Y)=a+o(1).
\tag{3}
\]

For a fixed line \(g_{x,j}\) and a fixed \(\theta\in\Theta_x\), there are exactly \(Q\) values of \(y\) satisfying \(y\equiv j-\theta\pmod n\). Hence every line occurs in exactly \(Qk\) sets \(E_y\). Since every row has the same size, \(A\) is **exactly uniform** on \(G_*\). Moreover

\[
 |G_*|=N^{h+o(1)},\qquad R=N^{h+o(1)},
\]

so

\[
 H(A)=h+o(1),\qquad H(Y)=h+o(1),\qquad
 H(A,Y)=h+a+o(1).
\tag{4}
\]

Conditional on every \(y\), \(P_u(A)\) is uniform on \(X\). Therefore \(P_u(A)\) is independent of \(Y\) and

\[
 H(P_u(A))=1+o(1),\qquad H(P_u(A)\mid Y)=1+o(1).
\tag{5}
\]

### 3.2 Simultaneous balanced projection fibers

Consider a fixed \(r\ne u\) in the height-\(T'\) family and a fixed image \(z\). Since \(P_u\) and \(P_r\) together determine a line, the \(P_r\)-fiber over \(z\) contains at most one line in each \(P_u\)-fiber. For a fixed \(y\), the selection events in different \(P_u\)-fibers are independent, and each occurring line is selected with probability \(k/n\). Thus the random fiber size

\[
 S_{y,r,z}=|\{g\in E_y:P_r(g)=z\}|
\]

is a sum of independent Bernoulli variables. By (1), its mean is at most

\[
 \frac{k}{n}\,N^{h-x_r+o(1)}=N^{a-x_r+o(1)}.
\tag{6}
\]

The key point is that \(a-x_r\ge a-1=1/5\). We use the elementary Poisson-binomial tail estimate

\[
 \Pr(S\ge t)\le (e\mu/t)^t\qquad(t>\mu),
\tag{7}
\]

where \(\mu=\mathbb E S\). If \(\mu\le N^{d+\varepsilon}\) with \(d\ge1/5\), put \(t=N^{d+2\varepsilon}\). The logarithm of the tail is then at most a negative quantity of order \(t\log N\) up to constants, which is super-polynomial in \(N\). The number of pairs \((y,z)\) is \(\exp(O(\log N))\). At each original index the number of slopes in the height-\(T'\) family is fixed before taking the Cartesian power, so \(m\) can also be chosen large enough that its logarithm is harmless in this union bound.

Consequently, after choosing a realization of the sets \(\Theta_x\), we may assume that **simultaneously for every \(y\), every indicated \(r\), and every \(z\)**,

\[
 S_{y,r,z}\le N^{a-x_r+o(1)}.
\tag{8}
\]

For \(r=u\), the same bound is immediate from the exact row degree \(k\).

It follows from (3), (8), and the support upper bound in (1) that

\[
 |P_r(E_y)|=N^{x_r+o(1)}.
\tag{9}
\]

More precisely, the lower bound is \(|E_y|/\max_z S_{y,r,z}\). Furthermore, conditional on \(Y=y\), every atom of \(P_r(A)\) has probability at most \(N^{-x_r+o(1)}\). Shannon entropy is at least min-entropy, so (9) upgrades to

\[
 \boxed{H(P_r(A)\mid Y=y)=x_r+o(1)}
\tag{10}
\]

uniformly in \(y\) and in every indicated \(r\). Thus the conditional fibers preserve the entire outer projection-entropy profile, not merely the one-sided cap in (7).

## 4. The realized interface and an abstract form of (6)

For every \(y\), \(E_y\subset G^m\) is a graph and satisfies

\[
\begin{aligned}
 |E_y|&=N^{a+o(1)},\\
 |P_r(E_y)|&\le N^{1+o(1)}
 &&(\mathrm{ht}(r)\le T'),\\
 |\{g\in E_y:P_u(g)=x\}|&=N^{a-1+o(1)},\\
 |\{g\in G^m:P_u(g)=x\}|&\ge N^{h-1+o(1)},
\end{aligned}
\tag{11}
\]

for every \(x\in P_u(E_y)\). The last line uses the original outer graph; the fibers in \(G_*\) already have size \(n\). Since \(1<b=16/15\), this is (12) with a stronger projection cap. Equations (3), (5), and (10) give (7), also with the stronger cap \(1\).

The accepted entropy inequality (2) remains valid for this \(A\) and \(W=Y\): \(A\) is uniform on the graph \(G_*\), and the type-class derivation of (2) applies to every such joint law.

There is also an **abstract entropy realization** of (6). Code \(X\) injectively into \(\mathbb Z_R\), and define \(D=Y-X\) in that cyclic group. Independence of \(X\) and \(Y\) and uniformity of \(Y\) give

\[
 H(D,X)=h+1+o(1),\qquad H(D+\lambda X)=h+o(1)
\tag{12}
\]

for every fixed integer \(\lambda\). Indeed, conditional on \(X\), the second variable is a translate of the uniform variable \(Y\). The same holds for a fixed rational \(\lambda\) when its denominator is coprime to \(R\); coprimality for any fixed finite coefficient set can be arranged by changing \(n,Q\) by asymptotically negligible amounts. This coding does not make \(D\) the direction of an actual line \(C\), and it does not realize the source's geometric identity for \(Y\).

## 5. High-entropy projections survive every finite exception enlargement

Fix

\[
 \gamma=\frac{16}{9}>h,\qquad \frac{h}{\gamma}=\frac9{10}.
\]

Choose a finite witness for (1) at exponent \(\gamma\). Let \(S\) be any fixed finite set of additional exceptional parameters. A bounded translate of the witness avoids \(S\), the original exceptions, and the current \(s,u\). As in Section 1 of `strict.md`, the finitely many permitted translates produce one fixed finite candidate set. Applying (2) to uniform \(B\) on the original outer graph gives

\[
 h\le \gamma\max_r H(P_r(B))+o(1).
\]

Finite pigeonholing and a further subsequence therefore give a fixed available \(r\notin S\) with

\[
 c=\lim x_r\ge \frac{h}{\gamma}=\frac9{10}.
\tag{13}
\]

The further subsequence can be chosen inside any putative selecting subsequence, so passing to a different subsequence does not evade the obstruction. Its fixed height is eventually below \(T'\), so (8)--(10) apply to it. In particular,

\[
 H(P_r(A)\mid Y)=c+o(1)\ge \frac9{10}+o(1),
\]

whereas the proposed uniform bound (A) would require

\[
 H(P_r(A)\mid Y)\le \frac ah+o(1)=\frac34+o(1).
\]

The gap is at least \(3/20\). Because \(S\) was an arbitrary fixed finite set, adding finitely many exceptional parameters does not evade this obstruction.

**Conclusion.** The uniform projection bound (A) is false for this fully constructed graph/distribution realization of (2), (7), (12), and the abstract entropy form of (6). The source's missing chain geometry must therefore be essential to any proof of (A).

## 6. Every extremal piece is too small

Retain the fixed \(r\) from (13). By (8), every \(P_r\)-fiber of every \(E_y\) has size at most

\[
 N^{a-c+o(1)}\le N^{3/10+o(1)}.
\tag{14}
\]

Suppose \(E'\subset E_y\) is \(h\)-extremal at scale \(N^e\), with exceptions contained in \(S\cup\{s,u\}\) and the original finite exceptions. Then \(r\) is not exceptional, so

\[
 |E'|=N^{he+o(1)},\qquad |P_r(E')|\le N^{e+o(1)}.
\]

Combining this with (14) gives

\[
 he\le e+a-c+o(1).
\]

Taking limits and using \(c\ge9/10\) yields

\[
 e\le\frac{a-c}{h-1}
 \le\frac{6/5-9/10}{3/5}=\frac12,
\]

and hence

\[
 \boxed{|E'|\le N^{4/5+o(1)}}.
\tag{15}
\]

This applies after any fixed finite exception enlargement, by choosing \(r\) outside that enlargement. It is also invariant under Cartesian powers, since all exponents are unchanged.

In particular, no extremal piece has full exponent \(a=6/5\) relative to \(E_y\). If \(K=N^{\delta+o(1)}\) extremal pieces cover a full-exponent subset of \(E_y\), then (15) forces

\[
 \boxed{\delta\ge a-\frac45=\frac25}.
\tag{16}
\]

Thus a finite or \(N^{o(1)}\)-cover by extremal pieces cannot work.

## 7. Outer lifting does not rescue the cover

The full-family cover count is not even the binding requirement. Work with one common fixed finite exceptional set for all pieces, as in the standard application of (10). Suppose that, after applying (10) to the pieces, one only needs

\[
 U=\bigcup_i P_u(E_i')
\]

to have exponent \(1\), so that lifting all outer lines over \(U\) still gives a graph of exponent \(h\). Let \(s\le4/5\) be the largest size exponent among the pieces. Since \(|P_u(E_i')|\le|E_i'|\le|E_i|\), the necessary outer-survival condition is

\[
 1\le \delta+s+o(1).
\tag{17}
\]

For a full-family cover, (16) is stronger; for outer lifting alone, the least possible number of pieces is \(K=N^{1-s+o(1)}\).

Equation (10) would bound each **individual** five-term sumset by \(N^{s+o(1)}\). A union, however, also has \(K^5\) mixed sums. Without a new mixed-sum theorem, the argument stops here. To give the repair its best possible chance, add the unproved and very generous hypothesis that every mixed sum also has size at most \(N^{s+o(1)}\). Then

\[
 \left|\sum_{j=0}^4u^jU\right|
 \le K^5N^{s+o(1)}
 =N^{5\delta+s+o(1)}.
\tag{18}
\]

Subject to (17) and \(s\le4/5\), the smallest exponent that this counting can produce is

\[
 \min_{s\le4/5}\bigl(5(1-s)+s\bigr)
 =5-4\cdot\frac45=\frac95.
\tag{19}
\]

Six evaluations and the source's injective interpolation map would therefore give only

\[
 5h=8\le 6\cdot\frac95=\frac{54}{5},
\]

which is no contradiction. To recover the source's contradiction one would need an output exponent strictly below

\[
 \frac{5h}{6}=\frac43,
\]

but even the generous mixed-sum count is worse by

\[
 \frac95-\frac43=\frac7{15}.
\]

For comparison, the desired un-decomposed exponent \(a=6/5\) would give \(5h-6a=4/5>0\), exactly the useful contradiction pattern. The decomposition destroys that margin.

## 8. Exact remaining bridge

This construction leaves the following precise obligation for a successful repair:

> Use the maximizing-chain geometry to rule out the balanced conditional profile (8)--(10), or prove a direct subextremal sumset theorem that avoids extremal-piece selection and also survives the outer union/lifting step.

Exception sets that vary without a common finite bound across pieces or across \(y\) are outside this no-go statement. In entropy terms, whenever \(x_r>a/h\), the constructed fiber has maximum \(P_r\)-fiber exponent \(a-x_r\). Retaining \(N^a\) lines over only \(N^{a/h}\) projection values would instead require average fiber exponent \(a-a/h\), which is strictly larger. Thus entropy averages alone cannot supply the required selection; a source-specific nonuniformity or recovery constraint is necessary.

The first source premises to examine are the algebraic recovery of \(B,C\) from \((A,Y)\), the identification of \(D\) with an actual line direction, and the maximizing property of \(q\). None is present in the abstract labels used here.

No stronger finite graph exponent and no family \(\beta_j\to1\) is claimed.

## Controls

`controls.py` checks all rational exponent identities above and enumerates a small cyclic biregular model, including exact row/column degrees and the integer-linear-form uniformity in (12). `controls.out` records a successful run. The finite model is only a control for the sampling identities, not evidence for the asymptotic projection theorem.
