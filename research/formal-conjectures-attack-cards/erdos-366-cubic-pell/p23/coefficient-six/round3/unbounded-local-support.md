# Unbounded cube-free coefficients remain everywhere locally admissible

Fix $q=F(646)$, $K=\mathbb Q(\alpha)$, $\delta=646-\alpha$ and $\beta=2+\alpha$. There are infinitely many positive cube-free integers $c=6r$ with $r$ prime such that
$$4c h^3-2-\alpha=\delta v^2$$
has an integral solution at each place. The local solutions satisfy the two endpoint fullness conditions at their own prime, $v_{23}(H-1)=1$ at 23, and any prescribed positive valuation of $z=\operatorname{Norm}_{K/\mathbb Q}(v)$ at $q$. Here $H=ch^3$, $X=4H-2$ and the endpoints are $(H-1)F(-X)^2$ and $HF(X)^2$. Each choice of $r$ fixes one global coefficient and the same global $\delta$ at every place.

## Choosing the new prime

Set $B=10^{10}$ and take $r>B$ splitting completely in the finite Galois extension obtained by adjoining the $M$th roots of unity and the square roots of all eleven conjugates of $-\beta/\delta$ to $K$. Take $M=27q\prod_{p\le B}p$ over rational primes. Chebotarev gives infinitely many such $r$. In particular $r$ is a cubic unit in $\mathbb Z_p$ at every $p\le B$ and at $p=q$. At $p=3$ this follows from $r\equiv1\bmod27$ and $v_3(1-r)>2v_3(3)$. At the other primes, lift the residue root one with derivative three. [Chebotarev density theorem](https://math.mit.edu/classes/18.785/2019fa/LectureNotes28.pdf)

At these places keep the earlier coefficient-six local value of $H=6h_0^3$ by setting $h=h_0/\sqrt[3]{r}$ in the local field. This preserves the exact local cover and both fullness marks, including the chosen valuations at 23 and $q$. At $p=r$, choose $h=r$. The upper half has depth four at $r$, the lower half is a unit, and $X\equiv-2\bmod r$. In every component above $r$, the cover ratio reduces to the nonzero square $-\beta/\delta$ by the splitting of $r$ in the chosen field. It lifts to an integral square by Hensel's lemma. The upper connector is a unit since $F(-2)=-23$. The lower connector supplies only even valuation. At the real place choose $h>0$ large, giving a positive square ratio at each real embedding. [Earlier marked local points](../../round3/marked-ray-control.md)

## All other primes

Let $p>B$ be different from $q$ and $r$. Thus $p$ does not divide $6c\cdot23q$. At an inert prime of $K$, the finite-field norm detects squares. Put $P(h)=F(4c h^3-2)/q$ in $\mathbb F_p[h]$. This polynomial is separable of degree 33 because $F$ is separable, $F(-2)=-23$ is nonzero modulo $p$, and $p$ is coprime to $12c$. The Legendre character sum for $P$ has absolute value at most $32\sqrt p$. The sum of $1+\chi_p(P(h))$ is at least $p-32\sqrt p$. Delete at most 39 residues where $P(h)=0$ or $4c h^3-2=\pm2$, losing at most 78 from this sum. A positive term gives an $h$ with $P(h)$ a nonzero square and $X\ne\pm2\bmod p$. The cover ratio is a square unit above $p$, and both endpoint half-factors are units. Also $F(X)$ is a unit. A nonunit lower connector contributes an even valuation.

At a split prime denote the eleven distinct roots of $F$ by $a_j$ and put
$$g_j(h)=\frac{4c h^3-2-a_j}{646-a_j}.$$
All denominators are units. The polynomials are separable and any product of distinct $g_j$ is separable. With Legendre character $\chi_p$ extended by zero, sum $\prod_j(1+\chi_p(g_j(h)))$ over $h\bmod p$. It is at least
$$p-\sqrt p\sum_{s=1}^{11}\binom{11}{s}(3s-1)=p-31745\sqrt p$$
by the quadratic character sum bound applied to each nonempty subset. Delete the at most 39 residues where a $g_j$ vanishes or $4c h^3-2=\pm2$, losing at most $39\cdot2048$. The remaining sum is positive for every $p>B$. A positive term gives eleven unit squares and both half-factors units. Choose any integral representative of its residue. Hensel's lemma gives the square ratio in all local components, and the endpoint marks follow as at the inert prime. [Quadratic character sums from the Hasse–Weil bound](https://www.mathe2.uni-bayreuth.de/stoll/teaching/ArithHypKurven-SS2019/Skript-ArithHypCurves-pub-screen.pdf#page=15)

These points prove the claimed local admissibility for infinitely many coefficients. The existence of a single globally marked integer on any of these coefficients remains open.
