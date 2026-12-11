# A cubic-field elliptic curve for index 19

Let $X=2S$, and write $t^3+t^2-6t-7=0$ and $L=\mathbb Q(t)$. The condition from the original source is $X\equiv 2\pmod{19}$ and $19^2\nmid X-2$. With $Q_{2j+1}(S)=U_j(S)-U_{j-1}(S)$ the polynomial $F(X)=Q_{19}(X/2)$ is
$$
X^9-X^8-8X^7+7X^6+21X^5-15X^4-20X^3+10X^2+5X-1.
$$
Its roots are the nine distinct real numbers $2\cos((2i+1)\pi/19)$, $0\le i<9$. This follows from the quotient of cosines for $Q_{19}$. The discriminant is $19^8$. In $L[X]$ the polynomial factors into the three conjugates of
$$
g(X)=X^3+tX^2+(t^2-5)X+6-t^2 .
$$
These identities can be checked from the defining cubic by taking a resultant. The discriminant of the cubic field polynomial is $19^2$. Its field discriminant is the same, since the only smaller possible value would be one, which the Minkowski bound excludes for a cubic field. Its cubic is irreducible by the rational root test and its square discriminant makes the field cyclic.

For any integer $X>2$ with $19\nmid F(X)$, the ideals of the three factors $g_i(X)$ are pairwise coprime. If a prime ideal divided two conjugate values, the reduction of $F$ would have a repeated root at $X$ modulo that ideal, so its rational characteristic divides $19^8$. On the source $X\equiv2\pmod{19}$, $F(X)\equiv F(2)=1\pmod{19}$. A positive integral square value of $F$ makes each of the three coprime ideals a square. All three elements are totally positive because each cubic factor has all its roots between $-2$ and $2$.

The Minkowski bound for the cubic field is $6\cdot19/27<5$. Both 2 and 3 are inert, as the defining cubic has no root modulo either prime. There is no ideal of norm 2, 3 or 4, so the class number is one. Moreover $t+1$ has norm one and signs $(-,-,+)$, since the three roots of the cubic lie in $(-3,-2),(-2,-1),(2,3)$. Its conjugates span the even signature vectors and $-1$ supplies the remaining direction. By Dirichlet's unit theorem the unit group modulo squares has order eight. Every totally positive unit is consequently a square. Each $g_i(X)$ is therefore an actual square in $L$.

Conversely a point on $E:Y^2=g(X)$ with rational integer $X>2$ gives $F(X)=\operatorname{Norm}(Y)^2$. Since $g(X)$ is integral so is $Y$, and its norm lies in $\mathbb Z$. Thus on the selected congruence class the rational-integer abscissa problem on this elliptic curve over $L$ is equivalent to the original square equation. The source still imposes the squarefree norm and the predecessor marks. At the boundary $X=2$, $g(2)=(t+2)^2$. This supplies a pointed 19-adic residue disk for the next round.

Tzanakis and Voutier's Lemma 6.12 permits degree 19. The cyclotomic rank bound of Daniels, Lozano-Robledo and Wallace in Theorem 1.2 requires $(q-1)/2$ to be prime and does not apply to $q=19$. [Published recurrence result](https://arxiv.org/pdf/2106.04523v4#page=22) · [Rank theorem and its hypotheses](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.1120.pdf#page=3)
