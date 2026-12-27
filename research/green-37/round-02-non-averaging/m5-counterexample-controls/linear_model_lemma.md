# Sharp control for linear finite-field entropy models

## Scope

This is an adverse control for the counterexample direction, not a proof or refutation of arithmetic Kakeya over the rationals. All arguments in the two lemmas below are my deductions from the definitions; I have not claimed literature novelty.

Let $\mathbb F$ be a finite field and let $V$ be a finite-dimensional $\mathbb F$-vector space. A **linear model** is obtained by putting the uniform distribution on an $\mathbb F$-linear subspace $L\subset V^2$ and letting $(X,Y)$ be the two coordinates. Write
$$\pi_r(X,Y)=X+rY\quad(r\in\mathbb F),\qquad \pi_\infty(X,Y)=Y.$$
All logarithms below have base $|\mathbb F|$; this normalizes away the field-size factor. For a linear map $T$, uniformity gives
$$H(T(X,Y))=\operatorname{rank}(T|_L).$$

For a finite slope set $R$ and output slope $s\notin R$, define the ratio attained by the model as
$$\rho_L(R;s)=\frac{H(\pi_s(X,Y))}{\max_{r\in R}H(\pi_r(X,Y))}.$$
If the denominator is zero we use the convention $\rho_L=1$ when the numerator is also zero and $+\infty$ otherwise. The theorem below concerns the nontrivial case of a positive denominator.

## Lemma 1 (direct sum of projection kernels)

Normalize by an invertible linear change of coordinates so that $s=\infty$, hence $\pi_s(X,Y)=Y$ and every $r\in R$ is finite. Suppose $Y|_L$ is injective. For each $r\in R$, put
$$K_r=\ker((X+rY)|_L).$$
Then the subspaces $K_r$ are independent: a sum $\sum_{r\in R}h_r$ with $h_r\in K_r$ vanishes only if every $h_r=0$. Consequently
$$\sum_{r\in R}\dim K_r\le \dim L.$$

### Proof

Suppose $\sum h_r=0$ and not every term is zero. Choose a relation with minimal nonempty support $I\subset R$. Minimality implies that every proper subcollection of $\{h_r:r\in I\}$ is linearly independent, while the whole collection has one relation. Thus
$$\dim\operatorname{span}\{h_r:r\in I\}=|I|-1.$$
Since $Y|_L$ is injective, the vectors $y_r=Yh_r$ also span a space of dimension $|I|-1$.

On the other hand, $h_r\in K_r$ gives $Xh_r=-r y_r$. Taking the $Y$ and $X$ coordinates of $\sum_{r\in I}h_r=0$ yields
$$\sum_{r\in I}y_r=0,\qquad \sum_{r\in I}r y_r=0.$$
The coefficient sequences $(1,\ldots,1)$ and $(r)_{r\in I}$ are linearly independent because the slopes $r$ are distinct and $|I|\ge2$. Hence the span of the $y_r$ has at least two independent linear relations and dimension at most $|I|-2$, a contradiction. $\square$

## Lemma 2 (sharp linear-model bound)

If $q=|R|\ge2$, every linear model satisfies
$$\boxed{\rho_L(R;s)\le \frac{q}{q-1}}.$$
Moreover, whenever $\mathbb F$ has at least $q$ elements, equality can occur after a projective change of coordinates. In particular, no sequence of linear models with $q\to\infty$ can have ratios bounded below by $1+\delta$ for a fixed $\delta>0$.

### Upper-bound proof

Normalize $s=\infty$ as above and put $d'=\operatorname{rank}(Y|_L)$. The numerator is $d'$. Choose a complement $L'\subset L$ to $\ker(Y|_L)$, so $\dim L'=d'$ and $Y|_{L'}$ is injective. Restricting the uniform distribution to $L'$ leaves the output entropy equal to $d'$ and cannot increase any selected projection entropy. It therefore suffices to bound the ratio for $L'$, whose denominator is no larger than that for $L$.

If some $\pi_r$ is injective on $L'$, the denominator on $L$ is at least $d'$ and the ratio is at most $1$. Otherwise every $e_r=\dim\ker(\pi_r|_{L'})$ is positive. Lemma 1 gives $\sum_r e_r\le d'$, so $e_{\min}=\min_r e_r\le d'/q$. Therefore
$$\max_r\operatorname{rank}(\pi_r|_L)
 \ge \max_r\operatorname{rank}(\pi_r|_{L'})
 =d'-e_{\min}
 \ge d'\frac{q-1}{q},$$
which proves the claim. $\square$

### Sharpness construction

First normalize the output to $s=\infty$. Let $r_1,\ldots,r_q$ be distinct finite slopes and let $V=\mathbb F^q$. Define diagonal $U=\operatorname{diag}(-r_1,\ldots,-r_q)$ and
$$L=\{(Uv,v):v\in V\},\qquad (X,Y)=(Uv,v).$$
Then $\dim L=q$ and the output $Y=v$ has entropy $q$. For each $i$,
$$X+r_iY=(U+r_iI)v$$
has diagonal entries $r_i-r_j$, exactly one of which is zero (at $j=i$). Its rank is therefore $q-1$. Every selected projection has entropy $q-1$, and $\rho_L=q/(q-1)$.

Projective invariance transports this example to any output slope $s$ and any $q$ distinct other slopes: map the normalized output $\infty$ to $s$ by an invertible linear change of coordinates. For the original normalization $s=-1$ and a set $R=\{r_1,\ldots,r_q\}$ of finite slopes not equal to $-1$, no transformation is needed: the same $L$ has $X-Y=(U-I)v$, which is injective because $-r_i-1\ne0$, while all $X+r_iY$ have rank $q-1$.

## Consequences for the full finite-field slope set

Over $\mathbb F_p$, take output $s=\infty$ and all $q=p$ finite slopes $R=\mathbb F_p$. The sharpness construction gives
$$H(Y)=p\log p,\qquad \max_{r\in\mathbb F_p}H(X+rY)=(p-1)\log p,$$
so the ratio is $p/(p-1)$. Lemma 2 shows that no linear model for this full slope set can do better. After projective normalization this is the model with output $-1$ and every proper projective slope except $-1$ selected. Hence this natural cyclic/linear family forces the ratio to $1$ as $p\to\infty$; it does not supply a counterexample bounded away from $1$.

## Nonlinear adverse control

The linear hypothesis cannot simply be removed. Over either $\mathbb F_3$ or the integers, take the uniform distribution on
$$G=\{(0,1),(1,0),(1,1)\},\qquad R=\{0,1,\infty\},\quad s=-1.$$
Then $X-Y$ takes three distinct values, so $H(X-Y)=\log3$. Each of $X$, $X+Y$, and $Y$ has one value of probability $1/3$ and one of probability $2/3$, so each has entropy
$$h_0=\log3-\frac23\log2.$$
Consequently
$$\rho=\frac{\log3}{h_0}=1.725982457879\ldots>\frac32.$$
This does not contradict Lemma 2 because $G$ is not a linear subspace. It also explains why the linear proof is only a control for the registered counterexample family, not a solution of the general problem.

## Transport and quantifier boundary

No integer AP-cover upper bound is claimed. Reduction modulo $p$ creates collisions that need not hold for integer representatives, so the finite-field identities cannot be inserted into the Green--Ruzsa transport. Even for an integer rational-slope example, the AP-cover threshold $K(R)=2MQ$ depends on the rational heights of all slopes. Thus a family with growing slope sets must track $K(R)$ before saying anything about fixed $k$. The construction here therefore leaves the general nonlinear rational-distribution problem entirely open.

Tensoring a fixed linear example only multiplies all entropies by the tensor degree and leaves its ratio unchanged. No multiscale average or unjustified endpoint interchange is used.
