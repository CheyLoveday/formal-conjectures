# Restricting the class number by its forced Euler factors

Assume the GRH input in Lamzouri, Li and Soundararajan. For a hypothetical exponent-seven field of discriminant $-p$ above the EKN census, the class number satisfies $h=7^r=\sqrt p\,L(1,\chi_{-p})/\pi$. The prior argument gives $11\le r\le15$. Its norm inequality gives $\chi_{-p}(\ell)=-1$ whenever $4\ell^7<p$, since $p$ is the sole ramified prime. These signs give a separate way to test the five candidate ranks. [Explicit bounds, §5](https://arxiv.org/pdf/1309.3595#page=16)

Set $x=m^2$, $A=1/\log x$ for any integer $m$ chosen in the program. Use the upper bound for $\log |L(1,\chi)|$ in §5.1 before replacing character values by one, and the lower bound (5.1). Both use a sum over $n=\ell^k\le x$ whose coefficient of $\chi(n)$ is

$$
\frac{1-kA\log\ell}{kn}
+
\frac{A\mp 2A^2/m}{(1\pm1/m)^2}\,\frac{\log\ell}{n}\,(1-n/x).
$$

The top signs belong to the upper bound. Every weight is nonnegative for the selected $m$. The upper conductor correction is $\log(p/\pi)A(1+A)/(m+1)$. The lower correction is $-\log(p/\pi)A(1+(1+1/m)A)/(m-1)$. The hypotheses $p\ge10^{10}$ and $x\ge100$ hold throughout, and every prime in the sums is smaller than $p$.

For an upper bound replace unknown prime values by $+1$ and use $(-1)^k$ for known inert prime powers. A lower bound uses $(-1)^k$ throughout. On each closed discriminant interval the code uses only inertness forced at its lower end and bounds both conductor corrections with its upper end. Integer fixed-point intervals enclose all arithmetic outwards. Rational atanh sums enclose each logarithm including its geometric remainder. The factor $\pi$ is enclosed between 3.14159 and 3.14160.

The 1,123 adjacent boxes exclude ranks 14 and 15 throughout. Outward-rounded windows for the remaining ranks are $[1.2484,3.0569]\cdot10^{21}$ for 11, $[7.8351,15.4135]\cdot10^{22}$ for 12, and $[4.7727,7.7718]\cdot10^{24}$ for 13. The subsequent trace proof covers all three windows independently. Run `python3 -B bands.py` to reproduce the integer endpoints. [Exact results](results.json) · [Interval code](bands.py)
