# A343099 via quadratic-order class groups

For $n \equiv 3 \pmod 8$, the integers with no representation as a sum of
three distinct positive odd squares are
$3,11,19,27,43,51,67,99,123,163,187,267,627$.
The deduction below uses Gauss's representation formula, Bhattacharjee's
classification of quadratic-order form class groups of exponent at most two,
and the cited $7/8$ nonvanishing theorem.

## 1. Every form class is its own inverse

Let $n>3$ be $3$ modulo $8$ and suppose it has no such representation.
The possible square residues are $0,1,4$, and only $1+1+1$ gives $3$ modulo $8$.
Every primitive signed three-square representation therefore has odd
coordinates and a repeated absolute value. Three equal absolute values in a
primitive representation would give $n=3$. Hence the primitive
representations are counted in groups of $24$ by positive coprime pairs
$(a,b)$ with $2a^2+b^2=n$. Gauss's formula says there are $24h(-n)$
primitive representations, so there are $h(-n)$ pairs. Here $h(-n)$ counts the
primitive reduced forms of discriminant $-n$, which can be nonfundamental.
[Voight, *Quaternion Algebras*, v0.9.14, Theorem 30.1.3](https://jvoight.github.io/quat/quat-book-v0.9.14.pdf#page=512)

Each pair yields the unordered root pair $\{\pm ba^{-1}\}$ of
$t^2\equiv-2\pmod n$. The inverse exists because a common prime divisor of
$a$ and $n$ would also divide $b$. If $(a,b)$ and $(c,e)$ have the same root
pair then $bc\equiv\pm ae\pmod n$. The identity
$(be-2ac)^2+2(bc+ae)^2=n^2$ gives $0<bc+ae<n$ and $|bc-ae|<n$.
Thus $bc=ae$ and coprimality gives equality of the two pairs. There are at
most two roots modulo each prime power dividing the odd integer $n$.
The Chinese remainder theorem bounds the total by $2^{\omega(n)}$, where
$\omega(n)$ is the number of distinct prime divisors of $n$. The roots are
units and come in distinct negation pairs, so $h(-n)\le 2^{\omega(n)-1}$.
[Issue #339, P1.1](https://github.com/CheyLoveday/erdos-code/issues/339)

For each coprime factorization $n=uv$ with $0<u<v$, the boundary construction
gives the primitive reduced form
$$
\begin{cases}
[u,u,(u+v)/4], & v\ge 3u,\\
[(u+v)/4,(v-u)/2,(u+v)/4], & v<3u.
\end{cases}
$$
The factors are odd and opposite modulo $4$, so the coefficients are integral.
Coprimality of the coefficients follows from $\gcd(u,v)=1$.
The reduction inequalities are $0<B=A\le C$ in the first branch and
$0<B<A=C$ in the second. From $[A,B,C]$ recover $(u,v)$ as
$(A,4C-A)$ or $(2A-B,2A+B)$ respectively. Allocating each full prime power
to a factor gives $2^{\omega(n)-1}$ unordered choices, since $n$ is nonsquare.
The bound on $h(-n)$ now shows that these are all the primitive reduced
forms of discriminant $-n$. [Issue #339, P1.2](https://github.com/CheyLoveday/erdos-code/issues/339)

In the group $C(-n)$ of proper primitive form classes, the inverse of
$[A,B,C]$ is represented by $[A,-B,C]$. If $B=A$, the substitution
$(x,y)\mapsto(x-y,y)$ takes the form to its inverse. If $A=C$, use
$(x,y)\mapsto(-y,x)$. Both substitutions have determinant one. Thus every
class is its own inverse and $C(-n)$ has exponent at most two.
[Bhattacharjee, Lemma 2.4](https://www.preprints.org/manuscript/202611.1131)

## 2. Classify and check the candidates

Under $\mathrm H(11/12)$, Bhattacharjee's Theorem 3 lists the negative
discriminants $D$ for which $C(D)$ has exponent at most two. The hypothesis asks for nonvanishing of
primitive Dirichlet $L$-functions at points where they are defined in
$\Re s>11/12$. The pinned OpenAI theorem supplies
nonvanishing for $\Re s>7/8$ away from that pole, which suffices since
$7/8<11/12$. Theorem 3 places $n=|D|$ in Appendix C. The case $n=3$ is
direct since the least sum of three distinct positive odd squares is $35$.
[Bhattacharjee, preprint v1, Theorem 3 and Appendix C](https://www.preprints.org/manuscript/202611.1131)
[OpenAI, pinned Lean theorem](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L19-L24)

Among the 101 entries in Appendix C, 34 are $3$ modulo $8$. The table gives
one triple of distinct positive odd roots for each of the 21 representable
entries. For the other thirteen entries, the exact search below exhausts
all triples $a<b<c$ because $c^2\le n$. The surviving set includes
the nonfundamental discriminants $-27$ and $-99$.

| $n$ | Roots $(a,b,c)$ | $n$ | Roots $(a,b,c)$ |
| ---: | :--- | ---: | :--- |
| 35 | $(1,3,5)$ | 483 | $(5,13,17)$ |
| 75 | $(1,5,7)$ | 555 | $(5,13,19)$ |
| 91 | $(1,3,9)$ | 595 | $(9,15,17)$ |
| 115 | $(3,5,9)$ | 715 | $(7,15,21)$ |
| 147 | $(1,5,11)$ | 795 | $(7,11,25)$ |
| 195 | $(5,7,11)$ | 1155 | $(13,19,25)$ |
| 235 | $(1,3,15)$ | 1435 | $(9,25,27)$ |
| 315 | $(5,11,13)$ | 1995 | $(23,25,29)$ |
| 403 | $(3,13,15)$ | 3003 | $(19,31,41)$ |
| 427 | $(9,11,15)$ | 3315 | $(25,29,43)$ |
| 435 | $(5,11,17)$ | | |

### Exact replay

The input below is the list of absolute discriminants in Appendix C, in its
five class-number groups. This uses integer square roots and checks both the
candidate count and the exact exception set. [Bhattacharjee, Appendix C](https://www.preprints.org/manuscript/202611.1131)

```python
from math import isqrt

appendix = (
    (3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163),
    (15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91,
     99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427),
    (84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312,
     315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708,
     715, 760, 795, 928, 1012, 1435),
    (420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380,
     1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315),
    (3360, 5280, 5460, 7392),
)

def witness(n):
    for c in range(5, isqrt(n) + 1, 2):
        for b in range(3, c, 2):
            a_squared = n - c*c - b*b
            if a_squared <= 0:
                break
            a = isqrt(a_squared)
            if a < b and a % 2 == 1 and a*a == a_squared:
                return a, b, c
    return None

discriminants = [n for group in appendix for n in group]
assert len(discriminants) == len(set(discriminants)) == 101
candidates = sorted(n for n in discriminants if n % 8 == 3)
represented = {n: triple for n in candidates if (triple := witness(n))}
exceptions = sorted(set(candidates) - represented.keys())
assert len(candidates) == 34 and len(represented) == 21
assert exceptions == [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627]
print(represented)
print(exceptions)
```

This deduction uses the preprint classification and the external
nonvanishing theorem as inputs. The [Lean review packet](README.md) records
the focused H3 and real-Abel results for the independent formal route.
Repository placement follows the
[2 October owner direction](../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md).
