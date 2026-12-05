# What an atom would imply about the beta-zero ordinates

For the ordinary race $D(x)=\pi(x;4,3)-\pi(x;4,1)$, a single positive beta-zero ordinate outside the rational convex hull of the other signed ordinates and zero would imply that the logarithmic density of $D>0$ exists. There is also a finite-scale test. Let $R(T)$ be the smallest absolute value of an extreme ordinate in the signed spectrum up to $T$, as defined below. If the limiting law has an atom of mass $p$ anywhere, then

$$
p\le 2\liminf_{T\to\infty}\frac{\log R(T)}{\log T}.
$$

Thus a sequence of subpower-sized extreme ordinates suffices for existence. The witness can change with $T$. Neither criterion has been verified for the actual zeros. These implications concern the ordinary prime counts and assume the Dirichlet GRH input in the [existing race packet](../inputs/PRIOR.md). The abstract Fourier and convexity lemmas below have no GRH hypothesis. Priority for these formulations is unassessed.

## 1. The probability space and the strict threshold

Let $\Lambda$ be the set of distinct signed nonzero beta-zero ordinates. Write $m_\gamma$ for multiplicity and $c_\gamma=m_\gamma/(1/2+i\gamma)$. Let $\Gamma=\operatorname{span}_{\mathbb Z}\Lambda$ have the discrete topology. Its compact dual $G$ has normalized Haar measure $m$, and $\chi_\gamma(g)=g(\gamma)$. The orbit $\alpha_t(\gamma)=e^{it\gamma}$ is dense because its annihilator is trivial. The limiting logarithmic law of $E(x)=D(x)\log(x)/\sqrt{x}$ is the Haar law of the real $L^2(G)$ function

$$
F(g)=1+\sum_{\gamma\in\Lambda}c_\gamma\chi_\gamma(g).
$$

Indeed, every finite trigonometric polynomial has the Haar law by Kronecker–Weyl, and the explicit formula supplies convergence of the dyadic truncations in logarithmic-time $B^2$. Orthogonality gives convergence with the same coefficients in Haar $L^2$. Lipschitz test functions pass to both limits. The central beta value is nonzero. The only frequency zero in this formula is the constant $1$. [Fiorilli, Lemmas 2.1, 2.2 and 2.5](https://arxiv.org/pdf/1210.6946v2) · [Earlier convention and variance audit](../inputs/PRIOR.md)

If $m(F=0)=0$, weak convergence gives the logarithmic density of $D>0$ as $m(F>0)$ and gives zero logarithmic density of ties. A positive atom would leave the sign limit undecided. The assertion that the sign limit fails would therefore imply the existence of a positive atom at zero. A proof of the converse is unnecessary and is unavailable here.

## 2. An extreme frequency gives a logarithmic small-interval bound

For $S\subset\Gamma$, write $\operatorname{conv}_{\mathbb Q}S$ for the finite rational convex combinations of its points in $V=\operatorname{span}_{\mathbb Q}\Lambda$. Say $v\in S$ is extreme when $v\notin\operatorname{conv}_{\mathbb Q}(S\setminus\{v\})$. In the ordinary order on the real line this definition would give the wrong test if the combination weights were real. The weights here must be rational.

**Proposition 1.** Set $S=\{0\}\cup\Lambda$. If $v\ne0$ is extreme in $S$, then for every real $u$ and $0<\varepsilon<1$,

$$
m(|F-u|\le\varepsilon)
\le \frac{\tfrac12\log(1+\|F-u\|_2^2)-\log|c_v|}
{\log(1/\varepsilon)}.
$$

In particular the whole law is atom-free.

1. **Construct an order.** Form the cone of finite, nonzero rational nonnegative combinations of $w-v$ with $w\in S\setminus\{v\}$. Extremality says this cone omits zero. It is closed under addition and positive rational scaling. Enumerate the countable $V$. Whenever neither $x$ nor $-x$ belongs to the current cone, adjoin $x$ and close under these operations. For $x\ne0$, a newly created zero would force $-x$ to be already in the original cone. Skip zero. The union and zero give a total translation-invariant order on $V$. Its restriction orders $\Gamma$, and each nonzero $w-v$ above is positive.
2. **Apply ordered Jensen.** The function $f=\overline{\chi_v}(F-u)$ has integrable absolute value, spectrum in the nonnegative cone, and constant Fourier coefficient $c_v\ne0$. The group $G$ is compact and connected since $\Gamma\subset\mathbb R$ is torsion-free. Helson–Lowdenslager's Jensen inequality gives $\int\log|F-u|\,dm\ge\log|c_v|$. This use of an order allows infinitely many positive-frequency coefficients in $L^2$. [Asmar–Montgomery-Smith, inequality (1)](https://arxiv.org/pdf/math/9503213#page=2)
3. **Bound the small interval.** By concavity, $\int\log^+|F-u|\le\frac12\log(1+\|F-u\|_2^2)$. Subtract the lower bound on the log integral to bound $\int\log^-|F-u|$. On the small interval the latter integrand is at least $\log(1/\varepsilon)$.

For a positive ordinate $v$, nonextremality is equivalent to the existence of a positive integer $k$ and finitely many integers $n_j$ with

$$
k v=\sum_j n_j\gamma_j,\qquad \sum_j|n_j|\le k,
\qquad \gamma_j>0,\quad\gamma_j\ne v.
$$

In a convex representation $-v$ may initially occur with coefficient $s$. Move that term to the left and divide by $1+s$. Fill any unused weight at zero. Clearing denominators gives the stated relation. Conversely any such relation supplies a rational convex combination from the indicated signed ordinates and zero. Thus one atom forces a relation with this *dominant coefficient* for **every** positive ordinate. Arbitrary integer relations need not have this property. A witness illustrating the distinction appears below.

## 3. Extreme frequencies of finite truncations

For large $T$ put $S_T=\{0\}\cup\{\gamma\in\Lambda:|\gamma|\le T\}$. Define $R(T)=\min\{|v|:v\in S_T,\ v\ne0\text{ is extreme in }S_T\}$. The largest positive ordinate belongs to this finite set of extreme points, by the usual real order. Finite $T$ is never itself enough for the limit below.

**Proposition 2.** For every $u\in\mathbb R$ and $p=m(F=u)$, one has $p\le2\liminf_{T\to\infty}\log R(T)/\log T$.

1. Let $F_T$ be the orthogonal projection onto $S_T$. The fixed-conductor zero count gives $N(2T)\ll T\log T$ with multiplicities, and its unit-interval form gives $m_\gamma\ll\log(2+|\gamma|)$. On each dyadic shell $T<|\gamma|\le2T$ these yield $\sum|c_\gamma|^2\ll\log^2(T)/T$. The same bound holds for $\|F-F_T\|_2^2$ by summing the geometric shells. [Bennett–Martin–O’Bryant–Rechnitzer, Corollary 1.2](https://arxiv.org/pdf/2005.02989#page=2)
2. With $\eta_T=(\log T)^2/\sqrt T$, Chebyshev's inequality yields $m(|F_T-u|\le\eta_T)\ge p-O(1/\log^2 T)$. Indeed on $F=u$ failure requires $|F-F_T|>\eta_T$.
3. Apply Proposition 1 to the finite polynomial $F_T$ using an extreme ordinate of magnitude $R(T)$. Since $\|F_T-u\|_2\le\|F-u\|_2$ and $|c_v|\ge(1/4+R(T)^2)^{-1/2}$, this gives
   $$(p-O(1/\log^2T))\log(1/\eta_T)\le O_u(1)+\tfrac12\log(1/4+R(T)^2).$$
   Now $\log(1/\eta_T)/\log T\to1/2$, proving the assertion.

In particular an atom $p>0$ would force a dominant-coefficient relation **within the truncation** for every positive ordinate $v\le T^{p/2-\delta}$ for all sufficiently large $T$, for each $0<\delta<p/2$. This is stronger than the assertion that a relation for each fixed $v$ might only turn up arbitrarily far out. A certificate excluding integer relations through a bounded coefficient size still leaves all larger denominators in the convex-hull question open.

## 4. Analyticity along an auxiliary group of translations

Write $\psi:V\to\mathbb R$ for a rational-linear function, with no topological condition from the usual real metric. Its values give $\tau_t\in G$ by $\tau_t(\gamma)=e^{it\psi(\gamma)}$. For $b\in\mathbb R$ let $P_bF$ be the orthogonal projection onto the frequencies with $\psi(\gamma)=b$, including the constant exactly when $b=0$.

**Proposition 3.** Suppose for some $d>0$ that $\sum_{\gamma\in\Lambda}|c_\gamma|^2e^{2d|\psi(\gamma)|}<\infty$. For every real $u$, outside one Haar-null set, $F=u$ implies $P_0F=u$ and $P_bF=0$ for each nonzero occupied $b$.

1. Let $A_k$ have Fourier coefficients $(i\psi(\gamma))^kc_\gamma$, retaining the constant of $F$ for $k=0$. With $C^2=1+\sum|c_\gamma|^2e^{2d|\psi(\gamma)|}$ one has $\|A_k\|_2\le Ck!d^{-k}$. For $0<r<d$, $\sum r^k|A_k(g)|/k!$ is integrable in $g$. The Taylor series in $t$ therefore gives an almost surely analytic function on $(-r,r)$. At each fixed such $t$ it equals $F(g\tau_t)$ in $L^2$, by its Fourier coefficients. Repeat on a countable sequence of overlapping intervals centered at integer multiples of $r$. On overlaps the analytic versions agree almost everywhere in $t$ for almost every $g$, by Fubini and translation invariance. They glue to one analytic version along almost every orbit.
2. For a good $g$, a nonconstant analytic version takes value $u$ on a time set of Lebesgue measure zero. Let $A$ be the measurable set of $g$ for which the version along the entire orbit is identically $u$. It can equivalently be defined by $F(g\tau_t)=u$ for almost every $t\in\mathbb R$, so is translation-invariant under $\tau_s$. Fubini on a unit interval gives $m(F=u)=m(A)$. On $A$, Fubini and invariance also give $F(g)=u$ for almost every $g$, hence the two sets agree modulo Haar-null sets.
3. For an occupied $b$, the time averages of $F(g\tau_t)e^{-ibt}$ on $[0,L]$ converge in $L^2(G)$ to $P_bF$. This holds on each character by direct integration and passes to $F$ by contraction. On $A$, the averages converge to $u$ for $b=0$ and $0$ otherwise. The occupied slices are countable, so the conclusions hold simultaneously.

If $\psi(\gamma)\ne0$ for every ordinate, then $P_0F=1$ and this proves regularity of every threshold other than $1$, including zero. Even when some ordinates satisfy $\psi(\gamma)=0$, any occupied nonzero slice with a rational extreme in its signed frequency set has $m(P_bF=0)=0$ by the ordered Jensen argument. This excludes atoms at **every** threshold. A nonempty finite slice suffices. So does any nonempty slice bounded on one side in native real ordinate, because local finiteness gives a native minimum or maximum. Real-valued $\psi$ gives an auxiliary real flow. It descends to a circle action when $\psi(\Gamma)\subseteq\mathbb Z$.

## 5. An intrinsic arithmetic test for auxiliary translations

Give each positive ordinate weight $w(\gamma)=\log(2+\gamma)$. Define a rational seminorm and its nullspace by

$$
h(x)=\inf\left\{\sum_{j=1}^k |q_j|w(\gamma_j):
x=\sum_{j=1}^k q_j\gamma_j,\quad q_j\in\mathbb Q,\ \gamma_j>0\right\},
\qquad N=\{x:h(x)=0\}.
$$

**Proposition 4.** There exists a single $\psi:V\to\mathbb R$ with $|\psi(x)|\le h(x)$ everywhere and $\ker\psi=N$. It satisfies Proposition 3 for beta zeros.

1. On $V/N$, $h$ defines a norm over $\mathbb Q$. Its metric completion is a real Banach space by extending scalar multiplication continuously from $\mathbb Q$ to $\mathbb R$. For every $x$ with $h(x)>0$, a norm-one real Hahn–Banach functional on the completion takes value $h(x)$ at its image.
2. Consider the set $K$ of all rational-linear maps with $|\psi(x)|\le h(x)$. It is a closed subset of the countable compact product $\prod_{x\in V}[-h(x),h(x)]$, hence a nonempty compact metric space. Each condition $\psi(x)\ne0$ for $h(x)>0$ defines an open dense subset. Density follows by convex interpolation with the functional in step 1. Baire's theorem imposes all these conditions simultaneously. This gives the prescribed kernel.
3. For every positive ordinate, $|\psi(\gamma)|\le\log(2+\gamma)$. Any $d<1/2$ with $d>0$ gives the required exponential moment by the dyadic estimate in Proposition 2, since a shell now contributes $O_d(T^{-1+2d}\log^2T)$.

Consequently, an atom at zero requires **both** of the following conditions.

- At least one positive ordinate $\gamma$ has $h(\gamma)=0$. Thus it admits exact rational representations of arbitrarily small weighted cost. A positive ordinate being rationally dependent on the rest only once does not suffice.
- In every nonzero coset of $V/N$ occupied by signed ordinates, the set of those ordinates has no rational extreme. In particular every such coset contains ordinates unbounded in both native real directions. If $N=V$ there are no such cosets and this second condition is vacuous.

There is also a size bound. Put $V_N=\sum_{\gamma\in\Lambda\cap N}|c_\gamma|^2$. Proposition 3 and the one-sided Chebyshev inequality imply $m(F=0)\le V_N/(1+V_N)$, since $P_0F$ is real with mean $1$ and variance $V_N$. A prospective atom of mass $p$ would require $V_N\ge p/(1-p)$ when $p<1$.

## 6. Controls, competing routes and open obligations

**Dependent model.** Let $a,b>0$ be rationally independent and give a Fourier model signed frequencies $\pm(b+na)$ for $n=0,1,\dots$, for example with the beta-style coefficients $1/(1/2+i\gamma)$ and their conjugates. Every positive frequency participates in a three-term progression relation, including $b=2(b+a)-(b+2a)$. No nonempty finite block has rational span independent of its infinite complement, which still spans $a,b$. Yet $\psi(a)=0$, $\psi(b)=1$ detects every frequency. The positive slice is one-sided. Also $b$ itself is rationally extreme. In a putative convex combination for $b$, comparison of the $b$ coefficients forces every occupied frequency to have positive sign and forces full total weight. Comparison of $a$ coefficients then gives $n=0$ throughout. The model therefore passes both criteria while having no self-sufficient ordinate. It makes no assertion about a Dirichlet spectrum.

**Unseen multiples.** Take any finite initial list of positive real frequencies. Above an arbitrarily large height, adjoin $M^j\gamma$ for every listed $\gamma$ and every positive integer $j$, using one sufficiently large integer $M$. Every listed $\gamma$ now belongs to the rational convex hull of zero and an unlisted point, and $h(\gamma)\le M^{-j}\log(2+M^j\gamma)\to0$. The same witness applies to the added frequencies. This construction preserves every computation on the initial range. It refutes the inference from finite-height exclusions to either global arithmetic test. It does not realize beta-zero counts or refute a beta-specific theorem.

The [exact model checker](check_models.py) computes the rational-coordinate convex hull of each signed progression of 3 through 65 positive frequencies and its high-multiple extension. All 63 initial hulls had the expected four vertices. All 63 extended hulls lost every initial vertex, and 12 exact rational upper bounds on logarithmic cost decreased below $10^{-26}$. Reproduce with `python3 -B research/idoneal/follow-ons/race-round2/existence/check_models.py` from the repository root. These are controls for the two examples.

**Shrinking errors can change the strict-sign average.** In ordinary time let $f(t)=\pi\max(0,\cos t)$, a continuous periodic nonnegative function of mean $1$ that vanishes for half of each period. On alternating intervals $[L_n,L_{n+1})$, $L_n=2^{2^n}$, add the positive or negative error $(-1)^ne^{-t}$. The $B^2$ class, limiting weak law and all finite moments agree with those of $f$. At the ends of the positive intervals the sign-positive proportion tends to $1$. At the ends of the negative intervals it tends to $1/2$. Indeed past intervals occupy a vanishing proportion, and outside any fixed neighborhood of the two cosine zero crossings the sign on the positive half is eventually stable. This example shows why unique ergodicity of the phase translation and even an exponentially shrinking normalization error do not decide the strict sign at an atom. It is not a construction of a prime-count error term.

**Source audit.** Devin's finite-block condition and Martin–Ng's self-sufficient-zero conditions would resolve the ordinary threshold if verified for the infinite beta spectrum. The arithmetic progression nonvanishing theorem of Martin–Ng guarantees many omitted points in each full vertical progression. It does not exclude individual dominant relations or rational representations of arbitrarily small logarithmic cost. Hayani's revised density-one theorem concerns the $p^{-1/2}$-weighted race. None of these sources establishes the arithmetic hypotheses above. [Devin, Theorem 2.2](https://arxiv.org/pdf/1706.06394#page=7) · [Martin–Ng, Theorem 1.5](https://arxiv.org/pdf/1710.00088#page=4) · [Martin–Ng, Theorem 1.1](https://arxiv.org/pdf/1109.1788) · [Hayani, Corollary 1.2](https://arxiv.org/html/2512.23302v3)

**Open arithmetic leaf.** Prove the subpower bound for $R(T)$ on unbounded heights, exhibit a global extreme, or exclude the nullspace and occupied-coset conditions in Section 5 for beta. The present argument supplies arithmetic consequences of a hypothetical failure and a quantitative link between a finite spectrum and atom size. It provides neither a proof of existence of the ordinary race density nor a counterexample. The abstract implications here are human proofs. No Lean verification or outside acceptance has been obtained.
