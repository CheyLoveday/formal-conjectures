# Saturated conditional defect: exact cap boundary and a linearization no-go

**Status: bounded partial result, not closure and not a counterexample.**  The cubic endpoint follows from the frozen full-chain cap.  Below the cubic, the same cap leaves a strictly positive, exactly computed defect.  I did not prove the uniform target there and did not construct a full-premise counterexample.  The finite model below is only an adverse/control realization; it does not have growing height and is not asserted to be an extremal sequence for the global infimum.

All entropies in Sections 1--4 are normalized by `log M`, with `o(1)` errors on the selected maximizing subsequence.  Write
\[
F(h)=h^3-4h+2,\qquad a=2h-2,\qquad R=(1-1/h)a,
\]
and let \(\alpha\) be the largest root of \(F\).  The required range is below the cubic, \(h<\alpha\), with the saturated values \(q=2\), \(x_s=x_u=x_v=1\), and \(y=h\).

## 1. Frozen source facts used here

The following are inputs from the frozen Davis chain, not new claims proved in this note.

* Direction uniqueness, the two meetings, and conditional independence give all the recovery maps in `strict.md` and the identities
  \[
  H(A,B,C)=3h-x_s-x_v+o(1),\qquad H(X,D)=h+q-x_v+o(1).
  \]
* The moving-\(q\) supremum and the conditional graph entropy inequality give the first-cut bound
  \[
  z_\lambda:=H(P_s(B)+\lambda D)\le z_0+o(1),
  \qquad z_0=\frac{hq-2h+1}{h-1},
  \]
  for nonzero small \(\lambda\), with the moving-height uniformity used in the second cut.
* At saturation this supplies \(a_y=H(A\mid Y)=a+o(1)\) and
  \[
  b_u=H(X\mid Y)=H(D\mid Y)=1+o(1),
  \]
  because \((X,Y)\mapsto(X,D)\) is bijective and \(H(X,D)=h+1+o(1)\).
* The outer projection cap gives \(x_r=H(Z_r)\le1+o(1)\).

No local entropy relaxation or discarded outer cap is used in the deduction below.

## 2. Exact recovery identity and the cap actually supplied by \(q\)-maximality

For every \(r\ne u\), \((Z_r,X)\) recovers \(A\), while \(X\) and \(D\) determine one another after conditioning on \(Y\).  Consequently
\[
w_r=H(A\mid Z_r,Y)=H(X\mid Z_r,Y)=H(D\mid Z_r,Y)
\]
and, since \(Z_r\) is a function of \(A\),
\[
\boxed{a_y=H(A,Z_r\mid Y)=b_r+w_r,\qquad b_r:=H(Z_r\mid Y).}
\]
Thus the target is exactly \(b_r\le a_y/h+o(1)\).  Also \(0\le w_r\le b_u\), and \(b_u\le a_y\) because \(X\) is a function of \(A\).  At saturation the last two sentences give the necessary range restriction
\[
\boxed{h\ge3/2.}
\]

The full second cut gives more than the local entropy relaxation.  For available \(r\notin F\cup\{s,u\}\), put
\[
\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.
\]
The exact coordinate identity is
\[
Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.
\]
Hence, uniformly on the required smaller-height range,
\[
H(Y,Z_r)\le H(Z_r)+H(W_r)
 \le 1+z_0+o(1).
\]
At saturation \(z_0=1/(h-1)\) and \(H(Y)=h+o(1)\), so
\[
\boxed{b_r\le b+o(1),\qquad b:=1+\frac1{h-1}-h.}
\]
Independently, \(b_r\le H(Z_r)\le1+o(1)\).  Therefore the full premises currently yield
\[
\boxed{b_r\le\min(1,b)+o(1),\qquad
w_r\ge a-\min(1,b)+o(1).}
\]
This argument uses the maximizing chain, the \(q\)-supremum, both cuts, the outer caps, moving-height uniformity, and the recovery maps.  It is not a data-processing attempt after conditioning on \(Y\).

## 3. Exact bounded partial result and its deficit

Let \(\varphi=(1+\sqrt5)/2\), so \(b=1\) at \(h=\varphi\), and \(b\) is strictly decreasing.  Since \(F(\varphi)=3-2\varphi<0\) and \(F\) is increasing on \([3/2,\infty)\), \(\varphi<\alpha\).  The displayed cap gives
\[
\boxed{
 w_r\ge
 \begin{cases}
 2h-3+o(1),&3/2\le h\le\varphi,\\[2mm]
 3h-3-\dfrac1{h-1}+o(1),&\varphi\le h\le\alpha.
 \end{cases}}
\]
The exact deficits from the desired lower bound \(R\) are
\[
R-(2h-3)=\frac{2-h}{h},
\qquad
R-(a-b)=b-\frac ah=-\frac{F(h)}{h(h-1)}.
\]
For \(3/2\le h<\alpha\), \(F(h)<0\), so the relevant deficit is strictly positive.  At \(h=\alpha\), however, \(b=a/h\), and hence
\[
b_r\le a/h+o(1),\qquad w_r\ge R+o(1)
\]
uniformly.  This proves the **cubic-endpoint case** of the target from the frozen premises.

Two exact below-cubic checks prevent an overclaim:

* At \(h=3/2\), \(a=1\), \(b=3/2\), and \(a/h=2/3\).  The second-cut cap is vacuous; even \(b_r\le1\) only gives \(w_r\ge0\), whereas the target is \(w_r\ge1/3\).
* At \(h=5/3\), \(a=4/3\), \(b=5/6\), and \(a/h=4/5\).  The proved lower bound is \(w_r\ge1/2\), while \(R=8/15\); the remaining deficit is \(1/30\).

Thus replacing \(b\) by \(a/h\) without using the cubic is invalid.

## 4. Precise missing moving-cut implication

Because \(r\ne u\), the coordinate identity gives an exact bijection
\[
(Z_r,Y)\longleftrightarrow(Z_r,W_r),
\]
so \(H(Z_r,Y)=H(Z_r,W_r)\).  Write \(z_r=H(W_r)\) (the actual entropy, not its cap) and define the nonnegative compression slack
\[
K_r:=x_r+z_r-H(Z_r,W_r)\ge0.
\]
At saturation,
\[
\boxed{b_r=x_r+z_r-h-K_r+o(1),}
\]
and therefore the target is **exactly equivalent** to
\[
\boxed{K_r\ge x_r+z_r-h-\frac ah+o(1).}
\]
The old cuts give only \(K_r\ge0\).  Since \(x_r\le1+o(1)\) and \(z_r\le z_0+o(1)\), a uniform
\[
K_r\ge\delta(h):=-\frac{F(h)}{h(h-1)}+o(1)
\]
would suffice.  This is stronger than necessary on fibers where the right-hand side is already negative, but it covers all worst-case \(x_r,z_r\) simultaneously.

A simpler sufficient uniform strengthening of the joint-cap route is
\[
\boxed{x_r+z_r\le h+\frac ah+o(1)}
 \qquad\text{for all required }r.
\]
In the worst case \(x_r=1\), it is enough to prove the stronger individual moving-cut bound
\[
\boxed{z_r\le z_*(h):=h+1-\frac2h+o(1).}
\]
The existing \(q\)-maximality cut instead has \(z_0=1/(h-1)\), and
\[
z_0-z_*=b-\frac ah=-\frac{F(h)}{h(h-1)}>0
 \qquad(3/2\le h<\alpha).
\]
The individual \(z_r\)-bound is sufficient, not logically necessary for the target; the displayed \(K_r\)-inequality is the exact bottleneck.  At \(q=2\), the upper maximality inequality \(Q\le q\) is by itself just the trivial pair cap \(Q\le x_u+x_v\le2\), so it supplies no positive \(K_r\) without an additional structural deduction.

## 5. Algebraic-matroid direction: why finite-dimensional linearization loses the full premise

Consider the standard linear graph model \(G=\{(Ld,d):d\in V\}\), with \(V\) finite-dimensional and directions unique.  Suppose \(\dim V=hn\), and the normalized outer cap requires \(\operatorname{rank}(L+tI)\le n\) for an available slope \(t\).  Since \(hn>n\), \(L+tI\) is singular, so \(-t\) is an eigenvalue.  For \(m\) distinct available slopes, the corresponding eigenspaces are independent and each has dimension at least \((h-1)n\).  Therefore
\[
\boxed{m(h-1)n\le hn,\qquad m\le\frac h{h-1}.}
\]
The same conclusion holds asymptotically if rank and entropy errors are \(o(n)\).

Saturation forces \(h\ge3/2\).  Consequently:

* for \(h>3/2\), a linear model has fewer than three available slopes, so it cannot even supply distinct available \(s,u,r\) with \(r\notin\{s,u\}\);
* at \(h=3/2\), it can have at most three;
* no fixed finite-dimensional linear model, and no sequence of such models at fixed \(h\), realizes the required unbounded moving-height family.

This is a no-go for adding exact linearizability as a premise, not a counterexample to the nonlinear Davis chain.  It also explains why finite-field two-/three-slope models cannot certify the full target.

### The nonvacuous boundary linear case

At \(h=3/2\) with three slopes, equality in the eigenspace count gives \(V=E_s\oplus E_u\oplus E_v\), each summand of dimension \(k=n/2\), and \(E_t=\ker(L+tI)\).  In the standard independent-kernel realization of the Davis sampling rule, \(Q=2n\) forces the maximizing triple to use all three distinct summands: if the two meeting parameters coincide at \(u\), the conditional rank is only \(k\), not \(2k=n\).

For any \(c\ne0\), componentwise rank computation then gives raw base-field entropies
\[
H(Y)=3k,\quad H(A\mid Y)=2k,\quad H(X\mid Y)=2k,
\quad H(A\mid Z_v,Y)=k.
\]
After normalization by \(n=2k\), the last value is \(w_v=1/2\), which exceeds the required \(R=1/3\).  The control explicitly verifies the \(\mathbb F_3\) instance for both nonzero \(c\), including conditional independence, every recovery map, all outer caps, and maximization of \(Q\) over every available triple.  This is a boundary equality-case control only.

## 6. Verification and scope

Run from this member directory:
```bash
python3 controls.py
```
The successful output is in `controls.out` and ends with `ALL EXACT CONTROLS PASS`.  The script uses exact SymPy identities and exhaustive finite enumeration; it does not test a universal asymptotic theorem.

**What is established:** the cubic-endpoint proof, an explicit below-cubic lower bound with its exact deficit, an exact nonnegative-slack reformulation of the target (plus a sufficient stronger moving-cut condition), and a proof that finite-dimensional linearization cannot carry the growing-height premise.

**What is not established:** the below-cubic uniform target, a full-premise counterexample, or any stronger finite graph exponent.  The frozen moving-\(q\) and conditional-entropy inputs are used as source facts, not independently formalized here.  Green 37 remains open.
