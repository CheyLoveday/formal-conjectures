# One cubic unit excludes a square lower half on the coefficient-six branch

Let $h>0$ be an integer, $H=6h^3$ and $L=H-1$. Write $k=\mathbb Q(\epsilon)$ with $\epsilon^3=6$. The integral element
\[
u=1-6\epsilon+3\epsilon^2
\]
has norm one, as follows from $1+6(-6)^3+36\cdot3^3-18(-6)\cdot3=1$. Its unique real conjugate is positive since its other two conjugates are complex conjugates. For every rational prime $p\mid L$, define
\[
\chi_p(h)=\left(\frac{1-6h^{-1}+3h^{-2}}p\right).
\]
Here $p$ is prime to $6h$ because $L=6h^3-1$, and the expression is nonzero modulo $p$ since it reduces the unit $u$ at a prime of $k$.

**For every even $h>0$, the product of $\chi_p(h)$ over the primes occurring to odd exponent in $L$ is $+1$.** If $v_{23}(L)$ is odd and the private squarefree part of $L$ is $b$, then
\[
\prod_{p\mid b}\chi_p(h)=-1.
\]
In particular $6h^3-1=23t^2$ has no solution in a positive even integer $h$ and an integer $t$. This excludes the entire $b=1$ lower shape of the original coefficient-six branch, independently of the upper kernel.

## An elementary proof of the same sign

Put $G=h^2-6h+3$ and $A=198h-109$. Exact multiplication gives
\[
L=(6h+36)G+A,\qquad 198^2G=A^2-970A+1.
\]
These identities give $\gcd(L,G)=\gcd(A,G)=1$. For even $h\ge6$, all three integers $L,G,A$ are positive and $3\bmod4$. Quadratic reciprocity for Jacobi symbols and the displayed identities now give
\[
\left(\frac{G}{L}\right)
=-\left(\frac{L}{G}\right)
=-\left(\frac{A}{G}\right)
=\left(\frac{G}{A}\right)=1 .
\]
The last sign follows from $198^2G\equiv1\bmod A$ and $\gcd(198,A)=1$. For $h=2,4$, direct evaluation gives $G=-5$ and $L=47,383$, with both signs $+1$. At every prime $p\mid L$ the unit value defining $\chi_p(h)$ is $G/h^2\bmod p$. Thus $(G/L)$ gives exactly the product over the primes of odd exponent. This proof requires no facts about the cubic field.

## The quadratic Hilbert symbols

Apply reciprocity to $A=h\epsilon-1$ and $u$. The relative product $\operatorname{Norm}(A)=L$ is exact. Its real Hilbert symbol is trivial because $u$ is positive, and the complex symbol is trivial. The odd places above 3 give no contribution since $A$ and $u$ are units. At any odd $p$ outside 3 the polynomial of $\epsilon$ is separable, since its discriminant is $-972$. If $p\mid L$ then only the linear factor $\epsilon\equiv h^{-1}\bmod p$ sees $A$ have positive valuation. The valuation equals $v_p(L)$. The odd local factors are therefore exactly the Legendre symbols in the product.

At 2 the polynomial $T^3-6$ is Eisenstein. At the unique dyadic place normalise the valuation by $v(\epsilon)=1$, so $v(2)=3$. The elements $A$ are units. If $h\equiv h'\bmod4$, their ratio differs from one by an element of valuation at least seven, which is greater than $2v(2)$. Applying Hensel's lemma to the square root at one proves that the dyadic squareclass is constant in each class modulo four.

Use the reference $h'=0$ for the residue class zero. Then $A=-1$ and all symbols except potentially the dyadic one are trivial, so reciprocity gives dyadic sign $+1$. In the residue class two use $h'=2$. The norm of $A$ is 47, the root is $\epsilon=24\bmod47$, and $u$ reduces to $34=9^2\bmod47$. Again all the other places give sign $+1$. Every even $h$ therefore has dyadic sign $+1$.

If $23\mid L$ the cubic residue condition forces $h\equiv3\bmod23$, since cubing is bijective over $\mathbb F_{23}$. Thus the root is $\epsilon=8\bmod23$ and $u$ reduces to 7, with $7^{11}\equiv-1\bmod23$. When this exponent is odd, the contribution at 23 must be cancelled by the private primes. The $b=1$ case has none. In the original branch, cube-fullness of the upper endpoint with $H=6h^3$ forces even $h$, so the exclusion applies at every height.

## Matched check

At $h=2418$ the upper connector has the [certified prime kernel](uniform-unit-signs.json), so it passes both of the upper reciprocity signs. The lower half is
\[
L=7\cdot23\cdot526858831.
\]
Its signs at $7,23,526858831$ are $+1,-1,-1$, and have product $+1$. The original lower endpoint still has depth one at 7. This checks that the lower unit condition, although necessary and strong enough to exclude $b=1$, can pass while both original fullness requirements fail. The [replay](lower_unit_sign.py) verifies the norm and the small exact control data by integer arithmetic.
