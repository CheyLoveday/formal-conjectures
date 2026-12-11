# An all-height exclusion on 51 Mordell curves

Let $L=(S-1)/2>0$ and $H=L+1$. Suppose $19$ divides $L$ to exponent one, $L/19$ is powerful, and $H$ is cube-full. Write $L/19=d u^2$ with $d$ squarefree and $H=h v^3$ with $h$ cube-free. Then

$$h^2(19d)^3>10^7.$$

This exclusion applies before imposing either the odd Pell index or the square condition on $Q_{19}$. The coefficients $d,h$ measure prime exponents modulo two and three. The inequality leaves their range unbounded.

## Proof

Unique factorization gives $19\nmid du$ and $d\mid u$, since an odd exponent in a powerful number is at least three. Similarly $\operatorname{rad}(h)\mid v$. Conversely these divisibilities and the indicated squarefree and cube-free conditions recover exactly the two fullness conditions. Consecutivity implies $\gcd(19d,h)=1$.

Put $D=19d$. Multiplying $h v^3-Du^2=1$ by $h^2D^3$ places the positive integral point

$$(X,Y)=(hDv,\ hD^2u)$$

on $Y^2=X^3-h^2D^3$. The inverse on integral points requires $X,Y>0$, $hD\mid X$ and $hD^2\mid Y$. These tests recover $u,v$ uniquely. Either sign for $Y$ gives the same original square.

Bennett and Ghadermarzi solved all the integral point problems with $0<|k|\le10^7$ in $Y^2=X^3+k$. Their section 4 describes the unconditional fundamental-unit certification for the Thue calculations. Their section 5 points to the tables used here. [Paper, pp. 642–643](https://personal.math.ubc.ca/~bennett/BeGh-LMSJCM-2015.pdf#page=10) · [Authors' negative-curve tables](https://personal.math.ubc.ca/~bennett/BeGa-data.html)

For each squarefree $d$ with $19\nmid d$ and $(19d)^3\le10^7$, enumerate the positive cube-free $h\le\lfloor\sqrt{10^7/(19d)^3}\rfloor$ coprime to $19d$. This gives 51 distinct curves. Fifteen have integral points, comprising 46 signed points in total. Exactly three pass the inverse integrality and positivity tests.

| $d$ | $h$ | $(X,Y)$ | $(u,v)$ | $(L,H)$ | Failed source condition |
|---:|---:|---:|---:|---:|---|
| 1 | 20 | $(380,7220)$ | $(1,1)$ | $(19,20)$ | $v_5(H)=1$ |
| 2 | 1 | $(266,4332)$ | $(3,7)$ | $(342,343)$ | $v_2(L/19)=1$ |
| 1 | 20 | $(2660,137180)$ | $(19,7)$ | $(6859,6860)$ | $v_{19}(L)=3$ and $v_5(H)=1$ |

These exhaust the inverse lifts without any cutoff on the heights of $X,Y,u,v$ or $S$. The second row is a positive control for the right mark and a negative control for the left mark. The first row reverses those outcomes, and the third tests the exact exponent at 19.

## Verification

The script pins each negative PDF by SHA-256 and compares its extracted curve headers against the complete distribution of the number of points per curve in the paper's Table 2. It tests the ordering and band of every header, then the declared counts, distinctness, sign symmetry and equation for every selected point. The ten files contain 834,604 nonempty negative curves. The output lists all 51 coefficient pairs, including zero rows, and every positive inverse lift. The PDF extraction used Poppler 25.06.0. The all-height claim uses the authors' published completeness calculation. [Verifier](mordell_wedge.py) · [Complete output](mordell-wedge.json)

One selected constant, $k=-6859$, falls within the independent von Känel–Matschke range $|k|\le10^4$. The rank-one list contains eight points modulo sign, one integral, namely $(19,0)$. This agrees with the Bennett–Ghadermarzi row and exercises the positive-$Y$ guard. The three older database issues identified on the independent data page concern $7823,-7086,-6789$. [Independent rank-one data, search for “a = -6859”](https://bmatschke.github.io/solving-classical-diophantine-equations/mordell-equation/allSolutions_r_1_maxA_10000_n_300.txt) · [Coverage and database notes](https://bmatschke.github.io/solving-classical-diophantine-equations/)

For a full replay, save the ten negative PDFs from the authors' page as `t0.pdf` through `t9.pdf` in increasing order of $|k|$. Run from this directory with Poppler's `pdftotext` on the path.

```bash
python3 mordell_wedge.py /path/to/negative-pdfs > /tmp/p19-mordell-wedge.json
cmp mordell-wedge.json /tmp/p19-mordell-wedge.json
```
