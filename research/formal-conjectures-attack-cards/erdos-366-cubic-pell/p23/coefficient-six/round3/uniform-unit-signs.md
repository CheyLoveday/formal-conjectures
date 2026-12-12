# A uniform prime-support restriction from the two Hilbert units

Let $F$ be the monic polynomial of $\alpha=2\cos(\pi/23)$, let $h>0$ be an integer and put $X=24h^3-2$. Write
\[
F(X)=23^eD z^2,\qquad e\in\{0,1\},\quad 23\nmid D,\quad D\text{ squarefree}.
\]
Let $u_1,u_2$ be the [two certified units](../round2/hilbert_units.py) of the degree-33 field $M=\mathbb Q(\alpha,\gamma)$ where $\gamma^3=9(2+\alpha)$ and $\eta=\gamma^2/3$. For any prime $p\mid D$, evaluate a unit written as $U_0(\alpha)+U_1(\alpha)\gamma+U_2(\alpha)\eta$ at
\[
(\alpha,\gamma,\eta)=(X,6h,12h^2)\pmod p.
\]
Its nonzero value determines a quadratic character $\chi_{j,p}(h)\in\{1,-1\}$. For **each** $j=1,2$,
\[
\boxed{\ \prod_{p\mid D}\chi_{j,p}(h)=(-1)^h\ }.
\]
This is uniform in the height, every private squarefree part, and both 23-adic cases. A cube-full upper successor with $H=6h^3$ requires even $h$, so the two products must both be positive. For a single private prime $p$ both unit values are required to be squares in its selected residue component. With several private primes their sign bits must have vector sum zero.

## Reciprocity without the reference prime in the denominator

Apply Hilbert reciprocity to the element $A=6h-\gamma$ and either unit. Its norm from $M$ to $K$ is $9(X-\alpha)$. At every real embedding $A$ is positive since $6h\ge6$ but $\gamma^3=9(2+\alpha)<36$. The archimedean factors are trivial.

At odd places outside 3 and 23 the polynomial of $\gamma$ is separable modulo the underlying prime of $K$. Only one degree-one factor can see $A$ vanish. Also a rational prime other than 23 dividing $F(X)$ splits completely in $K$, and exactly one of its primes has $\alpha\equiv X$. This shows that for such a prime $p$, the only possible nonzero valuation of $A$ is $v_p(F(X))$, at the root $\gamma\equiv 6h$. This gives precisely $\chi_{j,p}(h)$ when that valuation is odd. At 3 the absolute valuation of $A$ relative to $v_3(3)=1$ is $2/3$ since the first term has depth at least one. The resulting integral valuation in the ramified cubic completion is two, so both symbols are positive. At 23 the residue values of the two units are 6 and 18, obtained by $\alpha\equiv-2$ and $\gamma,\eta\equiv0$. Both are squares modulo 23, so 23 contributes no sign regardless of $e$.

The two dyadic completions are unramified with residue degrees 11 and 22. The exact trace formula and residue calculation from the [fixed-prime proof](../round2/argument.md) apply directly to $A$, using its odd-power normalization modulo four. The absolute product of its dyadic Hilbert symbols is positive in both rows for even $h$ and negative in both rows for odd $h$. This also follows from the exact control $h=3$ and the ratio $(6h-\gamma)/(18-\gamma)$, but the [checker](uniform_unit_signs.py) computes the unnormalised symbols for representatives $h=2,1$ independently. Combining the local factors gives both identities.

## Two controls and the limit of the test

The bounded searches examined the progressions $h=72+138n$ for $0\le n\le255$ and $h=138n$ for $1\le n\le2048$. They produced $h=2418$ with exact left depth one at 23 and $h=23046$ with $e=1$. In each case the private part of $F(X)$ is a single certified prime, both unit signs are positive, and the upper endpoint fails cube-fullness at that prime because its valuation there is two. The first control also fails the lower fullness requirement at 7. The [receipt](uniform-unit-signs.json) records the exact primes, the residues of both units, and the endpoint depths. The primality proofs are retained as [PARI ECPP certificates](uniform-prime-controls.ecpp). The verifier rejects a changed candidate-prime field in each certificate. [PARI certificate format and verifier](https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html#primecert)

The identities can obstruct an entire kernel when no selection of its compatible roots gives the required signs, as at $q=F(646)$. They only use the parity of the exponent in $F(X)$ at the selected root. The controls demonstrate that the signs can pass at depth one, and a proof distinguishing depth one from the marked depths at such surviving primes remains open.
