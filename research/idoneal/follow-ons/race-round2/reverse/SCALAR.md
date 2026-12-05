# A bounded polynomial detects the reverse race

**Theorem.** Assume GRH for the Dirichlet beta function. The ordinary race modulo four satisfies
$$
\underline\delta_{\log}\big(\pi(x;4,1)>\pi(x;4,3)\big)>10^{-8},
\qquad
\overline\delta_{\log}\big(\pi(x;4,3)>\pi(x;4,1)\big)<0.99999999 .
$$
This strengthens the Riesz-product bound by a factor of five. It uses finite, certified exclusions of particular relations and makes no hypothesis of linear independence. [Riesz-product proof, shared analytic inputs and truncation](README.md) · [Exact scalar bounds](scalar-receipt.json)

**1. Construct a test between zero and one.** Write $\gamma_1,\ldots,\gamma_9$ for the first nine positive beta-zero ordinates. Let $b=(330,195,154,122,109,93,86,78,71)$, $B=\sum_j b_j$, and
$$
X(y)=B^{-1}\sum_{j=1}^9 b_j\sin(\gamma_j y),\qquad
W(y)=P(X(y)).
$$
The polynomial in the checker has integer Chebyshev coefficients $c_0,\ldots,c_{22}$, with
$$
P(t)=\frac{1000+\sum_{j=0}^{22}c_j T_j(t)}{10^{12}+2000}.
$$
The coefficients were selected numerically. All subsequent checks use integers or rationals. To certify $0\le P(t)\le1$ on $[-1,1]$, expand $P(2u-1)=\sum_k a_ku^k$ and convert to the Bernstein basis of degree 22. Its $i$th coefficient is $\sum_{k\le i}a_k\binom ik/\binom{22}k$. A polynomial in the Bernstein basis takes values in the convex hull of its coefficients on $[0,1]$. Recursive bisection by de Casteljau's rule gives 58 subintervals whose coefficients all lie in $[0,1]$, with maximum depth 17. Thus the same bound holds for $W(y)$. [Coefficients and rational range checker](check_scalar.py)

**2. Pair the full race with the scalar test.** Let $F(y)=ye^{-y/2}(\pi(e^y;4,3)-\pi(e^y;4,1))$. All frequencies of $W$ have the form $k\cdot\gamma$ with $k\in\mathbb Z^9$ and $\sum_j|k_j|\le22$. This ball contains
$$
\sum_{j=0}^9 2^j\binom9j\binom{22}j=2{,}300{,}409{,}629
$$
vectors, by counting the nonzero coordinates, their signs and their magnitudes. The checker traverses the entire ball and compares to the certified beta ordinates. The sole possible coincidence at zero is $k=0$. The sole possible coincidences at positive ordinates are $k=e_j$, and negation covers negative ordinates. Every polynomial frequency lies below $22\gamma_9<625$ in absolute value. Every sum has bracket radius at most 22 units of $2^{-42}$, and every target zero contributes one more unit. Endpoint contact is counted as a possible coincidence. [Direct integer enumeration](check_spectrum.cpp) · [Complete zero census](../inputs/PRIOR.md) · [Raw coverage](spectra.txt)

As a result the mean $\langle FW\rangle$ equals the following integral over nine **independent dummy integration variables** $\theta_j$ uniform modulo $2\pi$. If $Z=\sum_j b_j\sin\theta_j/B$, it is
$$
\mathbb E[P(Z)] +
  \sum_{j=1}^9 \frac{2\gamma_j}{1/4+\gamma_j^2}\,
                 \mathbb E[\sin\theta_j\,P(Z)].
$$
Indeed, the only Fourier coefficients of $W$ that pair with $F$ are its constant and its nine pairs of first harmonics, and the frequency check shows those coefficients coincide with the corresponding torus coefficients. Each cosine term integrates to zero under $\theta_j\mapsto\pi-\theta_j$. Higher beta zeros contribute zero even if they have arbitrary multiplicities and relations beyond this frequency test.

The sine moments used to evaluate the expression are rational: odd moments vanish and $\mathbb E[\sin^{2j}\theta]=\binom{2j}{j}/4^j$. Multiplication of the nine finite exponential generating functions computes moments of $Z$ to degree 22. To insert $\sin\theta_j$, increase the sine moment index in that one factor. Substituting both ordinate bracket endpoints bounds the coefficient of each signed integral. This gives
$$-\langle FW\rangle>1.2\cdot 10^{-6}.$$
The rational certificate uses the published $B^2$ expansion of $F$ when pairing it with the fixed trigonometric polynomial. [Exact moment computations](check_scalar.py) · [Explicit formula](https://arxiv.org/pdf/1210.6946v2#page=8)

**3. Transfer to the strict event.** Let $d$ be the lower logarithmic density of $F<0$. Since $0\le W\le1$, the pointwise head bound and the mean-square tail bound from the first proof give
$$
1.2\cdot10^{-6}<103d+\sqrt{7.5\cdot10^{-7}d}.
$$
The right-hand side is less than $1.12\cdot10^{-6}$ when $d=10^{-8}$, giving the strict lower bound. This deduction works along a subsequence realizing the lower density and supplies no assumption about limiting mass at zero. [Truncation proof](README.md#2-transfer-the-weighted-mean-to-the-strict-reverse-density)

## Replay

Run from this directory. Each checker accepts `RACE_CENSUS` pointing to the certified `beta-census-3000.txt` and defaults to the earlier research directory. The native executable also accepts that path as its first argument.

```sh
c++ -O3 -std=c++17 -Wall -Wextra check_spectrum.cpp -o /tmp/idoneal-reverse-spectrum
/tmp/idoneal-reverse-spectrum > /tmp/idoneal-reverse-spectra.txt
cmp /tmp/idoneal-reverse-spectra.txt spectra.txt
python3 -B check_scalar.py > /tmp/idoneal-reverse-scalar.json
cmp /tmp/idoneal-reverse-scalar.json scalar-receipt.json
python3 -B check_reverse.py > /tmp/idoneal-reverse-riesz.json
cmp /tmp/idoneal-reverse-riesz.json receipt.json
```

The native checker also independently scans all 140,072,625 Riesz-product vectors. Both its direct enumeration and the earlier meet-in-the-middle search give one hit at zero and eleven at positive ordinates. The finite checks concern only the frequency combinations used by the two test polynomials.
