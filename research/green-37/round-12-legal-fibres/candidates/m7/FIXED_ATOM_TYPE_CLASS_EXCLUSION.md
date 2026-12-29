# Exclusion of fixed-atom coordinatewise type-class adversaries

## Outcome and scope

I prove that **no fixed-atom coordinatewise type-class sequence can satisfy
Davis P1 at any $h>1$** with an unbounded rational-height roster and boundedly
many varying exceptional slopes. This covers arbitrary multiplicity scalings
of the new Round-12 m14 four-slope graph, not only its Cartesian powers.
The argument is geometric projection injectivity, not a bounded-product,
finite-trend, entropy-only, or output-only substitution argument.

This excludes one concrete route to a full-premise adverse sequence. It does
not prove the uniform joint cap, does not exclude type classes whose atom set
grows with $n$, and is not Green-37 closure. The exact remaining obligation
for this construction method is stated in §4.

## 1. Fixed-atom coordinatewise type-class graphs

Fix a finite set $S=\{(x_i,y_i):i=1,\dots,r\}$ of rational pairs for which the
differences $y_i-x_i$ are pairwise distinct and nonzero. For each $n$, choose
positive integer multiplicities $k_{i,n}$ and put $K_n=\sum_i k_{i,n}$.
Let $T_n$ be the type class of words $g=(g_1,\dots,g_{K_n})\in S^{K_n}$
containing atom $i$ exactly $k_{i,n}$ times. Define

$$G_n=\{(A(g),D(g)):g\in T_n\},\qquad
A(g)=(x_{g_j})_{j=1}^{K_n},\qquad
D(g)=\frac{(y_{g_j}-x_{g_j})_{j=1}^{K_n}}2.$$

The map $g\mapsto(A,D)$ is injective, and the fixed-atom hypothesis makes
direction uniqueness immediate: equality of $D(g)$ and $D(g')$ gives
$y_{g_j}-x_{g_j}=y_{g'_j}-x_{g'_j}$ at every coordinate, hence $g_j=g'_j$.
Thus $N_n:=|G_n|=K_n!/\prod_i k_{i,n}!$.

The m14 graph is the special case $r=16$ with its listed atoms. Multiplicity
scaling multiplies every $k_{i,n}$ by a common factor, but the theorem also
allows the multiplicities and their proportions to vary arbitrarily with $n$.
These sequences need not be Cartesian products or bounded-factor products.

## 2. Finite collision roster and generic projection injectivity

For $t\in\mathbb Q$, the projection is coordinatewise

$$P_t(A,D)=A+tD=\left(x_{g_j}+\frac t2(y_{g_j}-x_{g_j})\right)_j.$$

For distinct atoms $p=(x,y)$ and $q=(x',y')$, their coordinate values collide
at $t$ exactly when

$$2(x-x')+t\big((y-y')-(x-x')\big)=0. \tag{1}$$

Write $\Delta=2(x-x')$ and $\Gamma=(y-y')-(x-x')$. If
$\Delta=\Gamma=0$, then $p=q$, contrary to the choice of distinct atoms.
If $\Gamma=0$, then $\Delta\ne0$ and (1) has no solution. Otherwise there is
exactly one solution $t=-\Delta/\Gamma$. Consequently the set

$$E(S):=\{t\in\mathbb Q:\text{(1) holds for some distinct }p,q\in S\}$$

is finite, with $|E(S)|\le\binom r2$.

**Lemma (generic injectivity).** If $t\notin E(S)$, then for every choice of
multiplicities,

$$|P_t(G_n)|=|G_n|=N_n. \tag{2}$$

*Proof.* For $t\notin E(S)$, the scalar map $(x,y)\mapsto x+t(y-x)/2$ is
injective on $S$. Thus $P_t(A(g),D(g))=P_t(A(g'),D(g'))$ identifies the atom
at every coordinate, so $g=g'$. The multiplicities are irrelevant. $\square$

For the exact 16-atom m14 set, direct rational computation gives

$$\begin{aligned}
E(S)=\{&0,\frac23,\frac45,\frac89,1,\frac{12}{11},\frac87,\frac65,
\frac{16}{13},\frac43,\frac{10}{7},\frac{16}{11},\frac32,\frac85,
\frac{12}{7},2,4\}.
\end{aligned}$$

It has only 17 elements. In particular $t=3,-1,1/2$ are outside $E(S)$, so
(2) holds at those slopes on every multiplicity-scaled m14 type class.

## 3. The full P1 exclusion

**Theorem.** No sequence $G_n$ as in §1 can satisfy all of the following for a
fixed $h>1$: $\mathbf M_n,\mathcal T_n\to\infty$,
$N_n=\mathbf M_n^{h+o(1)}$, bounded sets $F_n\subset\mathbb Q$, and

$$|P_t(G_n)|\le\mathbf M_n^{1+o(1)}
\quad\text{uniformly for }t\notin F_n,\ \operatorname{ht}(t)\le\mathcal T_n.
\tag{3}$$

*Proof.* Suppose $|F_n|\le J$. Since $E(S)$ is finite, choose $J+1$ distinct
integers outside $E(S)$. They form a finite good roster $\mathcal G$ of fixed
maximum height $H$. For all large $n$, $\mathcal T_n\ge H$, and by
pigeonhole some $t_n\in\mathcal G$ is outside $F_n$. By (2),
$|P_{t_n}(G_n)|=N_n$. Since $\mathcal G$ is fixed and finite, (3) would give
$N_n\le\mathbf M_n^{1+o(1)}$ uniformly along these choices.

Now put $\eta=(h-1)/3>0$. For this fixed $\eta$, the asymptotic size and
cap hypotheses allow both error displays to be made literal on every
sufficiently large index, uniformly on the fixed finite good roster:

$$\mathbf M_n^{h-\eta}\le N_n\le\mathbf M_n^{1+\eta}.$$

Consequently
$N_n/\mathbf M_n^{1+\eta}\ge\mathbf M_n^{h-1-2\eta}
=\mathbf M_n^{(h-1)/3}\to\infty$, contradicting the second inequality
because $\mathbf M_n\to\infty$. $\square$

The bounded exceptional sets cannot repair the failure: the same fixed finite
good roster works for every $n$, and $t_n$ may vary within it without changing
injectivity. This is an asymptotic proof from exact projection identities,
not an inference from finite projection-size trends.

**Generalization to arbitrary fixed-atom word graphs.** The multinomial type
formula is not used in the injectivity or P1 contradiction. If instead
$T_n\subset S^{K_n}$ is *any* nonempty set of words, with $G_n$ defined by the
same coordinatewise line formulas and $N_n=|T_n|$, then for $t\notin E(S)$ the
projection is already injective on the full word set $S^{K_n}$, and therefore
on $T_n$. Thus the theorem excludes every fixed-atom coordinatewise graph
sequence at $h>1$, including arbitrary symmetric restrictions, type classes,
and Cartesian powers. The P1 size premise is imposed directly on $N_n=|T_n|$.

**Recurrent-collision criterion for varying atoms.** More generally, let the
finite atom set $S_n$ vary with $n$, still with pairwise distinct nonzero
atom-direction differences, and let $E(S_n)$ be its atom-collision slopes.
If such a sequence satisfies P1 with $|F_n|\le J$, then every fixed set
$\mathcal G\subset\mathbb Q$ of $J+1$ slopes contains at least one $t$ for
which

$$\{n:t\in E(S_n)\}\quad\text{is infinite}. \tag{4}$$

Indeed, if all $t\in\mathcal G$ occurred as collision slopes only finitely
often, then after one finite index all their projections would be injective
on every $G_n$. Once $\mathcal T_n$ exceeds the finite roster heights,
pigeonhole would again leave an available $t\in\mathcal G\setminus F_n$ and
give the same contradiction $N_n=|P_t(G_n)|\le\mathbf M_n^{1+o(1)}$.
Consequently at most $J$ rational slopes can occur only finitely often as
atom-collision slopes; every other slope must recur infinitely often. Any
nonrecurring slope must eventually lie in every $F_n$. No converse is claimed:
recurrence is necessary, not a sufficient projection-size estimate.

## 4. Nonredundant remaining obligation for this method

Any coordinatewise type-class adverse sequence at $h>1$ must therefore have
an **unbounded atom/collision structure**: either the atom set $S_n$ grows, or
new independent coordinate forms are introduced so that the set of slopes at
which atoms collide is unbounded. Fixed atoms with growing multiplicities,
and in particular m14's four-slope certificate alone, cannot supply the
required moving-height outer caps. Growing-atom constructions remain open;
this theorem says nothing about them or about general nonlinear rational
graphs.

This is complementary to Round 11's exclusions of bounded-factor full
products and bounded-degree finite-field algebraic families. The present
objects are rational type classes with arbitrary varying multiplicities, and
the proof uses their fixed-atom coordinate geometry rather than a product or
finite-field rank budget.

## 5. Executable certificate

`fixed_atom_type_class_exclusion.py`:

* recomputes all 17 m14 collision slopes with `Fraction`;
* checks direction differences and the four roster slopes;
* certifies atom-level injectivity at $t=3,-1,1/2$;
* exhaustively replays a 60-word type class at those slopes and at a negative
  control $t=0$;
* checks the finite-good-roster/bounded-exception pigeonhole mechanism.

Run from `.ultramath/smy8hzmhr/m7/`:

```bash
python3 -B fixed_atom_type_class_exclusion.py
```

Expected final line: `FIXED-ATOM P1 EXCLUSION CONTROLS PASS`.
The toy enumeration is only a predicate control; the asymptotic exclusion is
proved in §§2–3, not inferred from it.
