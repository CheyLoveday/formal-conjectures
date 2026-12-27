# Fixed-gadget tensor controls over the rationals

This note concerns attempted **counterexamples** to arithmetic Kakeya built by tensoring a fixed finite distribution. It gives no upper bound on $SD(R;-1)$ for general distributions and no AP-cover lower bound. The deductions are self-contained; literature novelty is not asserted.

## 1. Gadgets and their bad slopes

Fix an output slope $s\in\mathbb Q\cup\{\infty\}$. A **gadget** is a finitely supported rational random pair $(X,Y)$ such that $\pi_s$ is injective on the support of $(X,Y)$. Write
$$S=H(\pi_s(X,Y))=H(X,Y)>0.$$
A slope $r$ is **bad** for the gadget if $\pi_r$ is not injective on its support. At a bad slope, $H(\pi_r(X,Y))<S$; at every other slope, the entropy is $S$.

If the support has $m$ points, every bad finite slope occurs for a pair of support points lying on a line of that slope, and a bad infinite slope occurs for a vertical pair. Hence there are at most $\binom m2$ bad slopes. For a gadget as defined above, the output $s$ is not bad.

There is also a useful complexity bound for arbitrary finite-support distributions, without output injectivity. If some selected $\pi_r$ is injective on the joint support, then $H(\pi_r)=H(X,Y)\ge H(\pi_s)$, so the entropy ratio is at most $1$. Consequently, a ratio strictly greater than $1$ forces every slope in $R$ to be noninjective on the support. With $m$ support points this forces
$$|R|\le\binom m2,\qquad\text{equivalently}\qquad m\ge\frac{1+\sqrt{1+8|R|}}2.$$
Thus no bounded-support family can attain any ratio $>1$ as $|R|$ grows, even before considering entropy deficits.

An invertible linear change of coordinates preserving $\pi_s$ up to a nonzero scalar preserves the joint and output entropies and permutes slopes. I call the resulting distributions **output-preserving projective images** of the gadget. Their bad-slope entropy drops are the same finite collection of positive numbers as for the original gadget.

## 2. Upper control for every tensor product of one gadget orbit

Let $P$ be the number of bad slopes of the gadget and let
$$\delta_{\max}=\max_{r\text{ bad}}\bigl(S-H(\pi_r(X,Y))\bigr).$$
Consider independent coordinates $(X_j,Y_j)$, $1\le j\le n$, each an output-preserving projective image of this fixed gadget. Let $(\mathbf X,\mathbf Y)$ be their product. For a finite set $R$ of $q\ge2$ slopes not containing $s$, define
$$\rho=\frac{H(\pi_s(\mathbf X,\mathbf Y))}{\max_{r\in R}H(\pi_r(\mathbf X,\mathbf Y))}.$$
Then, whenever $q>P\delta_{\max}/S$,
$$\boxed{\rho\le \left(1-\frac{P\delta_{\max}}{qS}\right)^{-1}}.$$
In particular, every sequence of such products with $q\to\infty$ has $\rho\le1+O(1/q)$, regardless of how $n$ and the coordinate transformations grow. Thus fixed-gadget tensoring cannot give ratios bounded below by $1+\varepsilon$ for a fixed $\varepsilon>0$.

### Proof

Output injectivity and independence give $H(\pi_s(\mathbf X,\mathbf Y))=nS$. For a slope $r$, let $Z_r$ count coordinates in which $r$ is bad. In a good coordinate the projection entropy is $S$; in a bad coordinate it is at least $S-\delta_{\max}$. Therefore
$$H(\pi_r(\mathbf X,\mathbf Y))\ge nS-Z_r\delta_{\max}.$$
Every coordinate has only $P$ bad slopes altogether, so $\sum_{r\in R}Z_r\le nP$. Some $r_0\in R$ consequently has $Z_{r_0}\le nP/q$. For this slope,
$$\max_{r\in R}H(\pi_r(\mathbf X,\mathbf Y))
 \ge nS-\frac{nP\delta_{\max}}q.$$
Dividing by $nS$ proves the displayed bound. The positivity hypothesis is exactly what makes the final denominator positive. $\square$

For $q\ge2$ there is also the elementary universal control $\rho\le2$: for distinct $r,r'\in R$, the joint map $(\pi_r,\pi_{r'})$ is injective, so
$$H(\pi_s)\le H(\mathbf X,\mathbf Y)
 \le H(\pi_r)+H(\pi_{r'})\le2\max_{t\in R}H(\pi_t).$$
Thus the hypothesis on $q$ causes no hidden division by zero in any asymptotic conclusion.

## 3. Exact triangle-orbit control

Take the uniform distribution on
$$G=\{(0,1),(1,0),(1,1)\},\qquad s=-1.$$
The output values of $X-Y$ are $-1,1,0$, so the output is injective and $S=\log3$. The projection values at finite $r$ are $r,1,1+r$. These have a collision exactly when $r=0$ or $r=1$; together with $Y$, whose values are $1,0,1$, the complete bad set is
$$\mathcal B=\{0,1,\infty\},\qquad P=3.$$
At each bad slope the multiplicities are $2,1$, so the entropy is
$$h_0=\log3-\frac23\log2.$$
Consequently
$$\delta:=\delta_{\max}=\log3-h_0=\frac23\log2.$$
For **every** product of output-preserving projective images of this triangle and every $q\ge2$, if $q>2\log2/\log3$, then
$$\boxed{\rho\le \left(1-\frac{2\log2}{q\log3}\right)^{-1}}.$$
At $q=3$ this becomes
$$\rho\le\frac{\log3}{h_0}=1.725982457878719\ldots,$$
which the single triangle attains. Hence the incidence control is sharp for the triangle orbit at $|R|=3$.

## 4. A rational construction for every finite slope set

The following construction checks that the $O(1/q)$ obstruction is not an artifact of restricting to a special $R$. It also gives an explicit, albeit weak, lower bound on $SD(R;-1)$ using only integer support points.

Normalize the output to $s=\infty$. For example, $\phi(r)=2r/(r+1)$ sends the original output $-1$ to $\infty$ and sends the triangle's bad set $\{0,1,\infty\}$ to $\{0,1,2\}$. Explicitly, the normalized triangle can be written $(X_1,Y_1)=(-2X,X-Y)$. Its projections at slopes $0$ and $1$ are $X_1$ and $X_1+Y_1$, both with entropy drop $\delta$. Given distinct target slopes $r,r'$, define a new gadget by
$$X_2=(r'-r)X_1-rY_1,\qquad Y_2=Y_1.$$
Then $X_2+rY_2=(r'-r)X_1$ and $X_2+r'Y_2=(r'-r)(X_1+Y_1)$, so both target slopes are bad with entropy drop $\delta$, while the output $Y_2$ is unchanged. A singleton target slope is handled by pairing it with any auxiliary slope. This also proves the required two-transitivity directly.

To treat arbitrary original $R$ with $q=|R|\ge2$ and $-1\notin R$, first apply $\phi$, so that all selected slopes are finite and the output is $\infty$. Pair the elements of $\phi(R)$, setting $u=\lceil q/2\rceil$. For each pair and each $j=1,\ldots,t$, use an independent transformed triangle whose two designated slopes are bad. There are $n=ut$ coordinates. Every selected slope is bad in at least $t$ coordinates, each with entropy drop $\delta$, and every coordinate has projection entropy at most $S$. Hence
$$\max_{r\in\phi(R)}H(\pi_r(\mathbf X,\mathbf Y))
 \le utS-t\delta.$$
The output entropy is $utS$, so
$$\rho\ge \frac{uS}{uS-\delta}.$$
Projective invariance restores the original output $-1$. Any exponent $E$ satisfying the defining entropy inequality must be at least the ratio attained by this distribution. Thus $SD(R;-1)$, the least such exponent, satisfies
$$\boxed{SD(R;-1)\ge
 \left(1-\frac{2\log2}{3\lceil |R|/2\rceil\log3}\right)^{-1}}$$
for every finite $R$ with $|R|\ge2$ and $-1\notin R$. All transformed supports can be put in $\mathbb Z^2$ by clearing finitely many denominators, an invertible scaling that preserves every entropy.

This lower bound tends only to $1$ as $|R|\to\infty$. It neither matches the known strong constructions for small structured slope sets nor supplies a uniform lower bound bounded away from $1$.

## 5. Exact remaining obstruction

A refutation using entropy distributions would require gadgets whose complexity grows with $R$: larger supports, more bad slopes, probabilities degenerating with $q$, or genuinely non-product dependencies. The support-size lower bound $m\ge(1+\sqrt{1+8q})/2$ is necessary for any ratio $>1$, but it is not sufficient for a ratio bounded away from $1$. The controls here do not rule out growing gadgets.

More precisely, the first exact gap is the absence of a uniform positive lower bound on the total bad-slope incidence/deficit per unit output entropy for arbitrary rational distributions. Fixed gadgets have a finite incidence budget $P$ and a fixed maximum deficit $\delta_{\max}$. Growing gadgets could evade the $1+O(1/q)$ control, but no such family with ratio bounded away from $1$ was found.

Even a successful finite-field construction would still face the separate modular-to-integer transport obstruction described in `linear_model_lemma.md`. The rational construction in Section 4 avoids that obstruction but has exponent tending to $1$, so it does not refute Green 37.

These are adverse controls for counterexample mechanisms. They do not improve Katz--Tao's $\alpha$, do not prove $E_k\to1$, and do not use the rejected averaging of transport certificates as a proposed solution.
