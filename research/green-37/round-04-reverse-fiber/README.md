# Reverse-fiber lower bound — direct attack

## Outcome

**The bound was not proved.** No Ultramath run was used. The direct analysis gives an exact reformulation of the missing estimate and identifies the information inequality that the full chain must still supply. It also rules out the most tempting data-processing shortcut.

Throughout, use the accepted chain notation from `strict.md`: $D=d(C)$, $X=P_u(A)$, $Y=X+cD$ with $c\ne0$, $Z_r=P_r(A)$, and

$$a_y=H(A\mid Y),\qquad b_u=H(X\mid Y)=H(D\mid Y),\qquad
w_r=H(A\mid Z_r,Y)=H(D\mid Z_r,Y).$$

The second expression for $w_r$ follows because, for $r\ne u$, $(Z_r,X)$ recovers $A$, and $X,D$ are information-equivalent after conditioning on $Y$. Write $R=(1-1/h)a_y$. The requested assertion is $w_r\ge R+o(1)$.

## 1. Exact conditional-information form

Since $I(Z_r;D\mid Y)=H(D\mid Y)-H(D\mid Z_r,Y)$,

$$\boxed{I(Z_r;D\mid Y)=b_u-w_r.}$$

Consequently the requested bound is exactly

$$\boxed{I(P_r(A);d(C)\mid Y)\le b_u-(1-1/h)a_y+o(1).}\tag{T}$$

This is not a weaker informal heuristic: it is the same assertion after one conditional-entropy identity. The earlier precursor $b_u\ge R$ is necessary because mutual information is nonnegative, but it does not imply (T).

## 2. What the chain gives unconditionally

Put $V=P_v(B)$ and $Q_r=H(Z_r,V)$, and let $x_r=H(Z_r)$. Conditional on $V$, $Z_r$ and $D$ are independent: $D$'s conditional law depends only on $V$, and the original $A,C$ conditional independence gives factorization after averaging over $B$. Also $H(D\mid V)=h-x_v$. Therefore

$$H(Z_r,D)=H(Z_r,D,V)=Q_r+h-x_v,$$

and hence

$$\boxed{I(Z_r;D)=x_r+x_v-Q_r.}\tag{U}$$

For the maximizing parameter $u$, $Q_u=q$, so at saturation $x_u=x_v=1$ and $q=2$ gives $I(Z_u;D)=0$. This is a genuine exact chain invariant, not a scalar assignment.

It still does not control the **conditional** mutual information in (T). Unconditional independence or small mutual information does not in general imply conditional independence or a matching upper bound.

## 3. The precise interaction budget

Since $Y=X+cD$ is a bijection with $X$ after conditioning on $D$, the chain rule gives

$$I(Z_r;D\mid Y)=I(Z_r;D)+I(Z_r;X\mid D)-I(Z_r;Y).$$

Define the conditional interaction

$$\mathcal J_r:=I(Z_r;X\mid D)-I(Z_r;Y).$$

Then (T) is equivalent to

$$\boxed{\mathcal J_r\le b_u-(1-1/h)a_y-I(Z_r;D)+o(1).}\tag{J}$$

At the maximizing saturated parameter, $I(Z_u;D)=0$, so this becomes $\mathcal J_u\le b_u-(1-1/h)a_y$. Below the cubic, the term $I(Z_r;D)$ from (U) must also be included; it cannot be dropped or assigned the wrong sign.

The full chain's two cuts and independence identities supply (U), but they do not by themselves supply (J). The XOR control below shows why conditional mutual information can increase strictly even when the unconditional mutual information is zero.

## 4. Why the tempting data-processing argument fails

A tempting claim is $I(Z;D\mid X+D)\le I(Z;D)$. It is false. Let $X,D$ be independent uniform bits, $Z=X$, and $Y=X\oplus D$. Then $I(Z;D)=0$, but

$$I(Z;D\mid Y)=H(D\mid Y)-H(D\mid Z,Y)=1-0=1.$$

This is a scalar information-theoretic countercontrol, not a graph realization. It shows exactly why (U) cannot simply be inserted into (T) without an additional chain-specific estimate.

The restricted graph chain in `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/below_cubic_reverse_fiber.md` gives the sharper graph/distribution version of the low-$b_u$ regime: there $b_u=0$ and $w_r=0$, while the outer projection cap and global $q$-maximality deliberately fail. Thus those global premises must be what closes (J); elementary recovery identities alone cannot do it.

## 5. Endpoint check and remaining obligation

At saturation, $b_u=1$ and $a_y=2h-2$, so

$$R=(1-1/h)(2h-2)=\frac{2(h-1)^2}{h}.$$

For $1<h<2$, $R\le1$, because $2(h-1)^2\le h$ is equivalent to $(2h-1)(h-2)\le0$. Thus the necessary precursor $b_u\ge R$ holds at the endpoint. But the actual requested estimate still requires (T), which is exactly what the original projection bound $H(P_r(A)\mid Y)\le a/h$ supplied there.

Below the cubic, the smallest new theorem identified by this attack is:

> Prove the conditional interaction bound (J), using the maximizing-chain geometry and growing-height uniformity, or prove (T) directly. In particular, rule out an XOR-like increase of $I(P_r(A);d(C))$ after conditioning on $Y=X+cD$.

No stronger finite graph exponent, no $\beta_j\to1$, and no Green 37 closure follows from the identities above.

## Controls

`controls.py` verifies the exact mutual-information identities on a random finite distribution, evaluates the XOR counterexample exactly, and recomputes the endpoint inequality. Its output is in `verification.txt`. These are algebra/finite controls, not a proof of the full-chain estimate.
