# When a sparse return forces a deficit at its own supplier

Consider a prospective second visit $s$ emitting 5. Let $p$ be its immediate positive supplier. Freeze all positions before the return except one positive free position $x$ strictly between the first visit and the last supplying departure. The multiset $G$ of fixed positions includes the final occurrence of $p$, the first $s$ and both initial zeros. Require $x\ne s$ and exactly one earlier $s$. Use $Q_G(p)$ for **all** position pairs at the supplier and $R_G(s)$ for the positive pairs at the return. Put $c_G(t)=0$ outside the nonnegative labels.

The free position earns $c_G(p-x)$ pairs at $p$, including the two zero partners when $x=p$. It costs $c_G(s-x)$ positive pairs at $s$ for $0<x<s$ and zero for $x>s$. All these pairs have the free position as one endpoint. The second copy of $s$ adds no positive pair at $s$. Therefore the eligible supplier increments are exactly the following spectrum in the two-count projection:
$$
\{c_G(p-x):x>0,\ x\ne s,\ R_G(s)+[x<s]c_G(s-x)=1\}.
$$
If $s-Q_G(p)$ lies in a gap of this spectrum, the two departures cannot both be exact. For any nonnegative-deficit candidate under the return constraint, the least eligible increment above the required value supplies a **lower** bound on the compulsory deficit at $p$. If no increment reaches the required value, even a nonnegative-deficit candidate is impossible. The donor providing the increment has value $u=p-x$ and its companion label at the return is $u+s-p$. This translation is why the pair counts must be tested jointly.

With $m$ free positive positions, each old-new contribution at $p$ is still priced this way. A budget of zero at $s$ permits at most $m g_0$ old-new pairs at $p$. With budget one it permits at most $m g_0+\max(0,g_1-g_0)$ for $m\ge1$, where $g_j$ is the maximum supplier gain among labels costing exactly $j$ (zero for an empty such class). Distinct new positions may create additional positive pairs at either sum. Including at most $\binom m2$ at $p$ and discarding new-new costs at $s$ gives a necessary upper bound. The exact one-position spectrum can be stronger than that upper bound.

## Strict examples on both return branches

Use the genuine 64-term prefix followed by a free filler. Fix $s=181$. On the branch starting with 2 put $p=180$. On the branch starting with 3 put $p=176$. For odd $N=21$ or $101$ add $N-5$ copies of 6 and $(179-N)/2$ copies of $p-4$ to the prefix. On the 3 branch also add one copy of 180. Follow the filler by $181,h,6,x,p,181,5$, with $h=2$ or 3 as selected. On both branches the first two departures $181\to h\to6$ are exact on this word. The fixed positions have one positive pair at 181 and $Q_G(p)=181-N$. Thus the free cell must earn exactly $N$ while costing zero.

| $N$ | Increment required at final supplier | Greatest zero-cost increment | Consequence |
| ---: | ---: | ---: | --- |
| 21 | 21 | 79 | The only nonnegative-deficit choice is $x=4$, forcing deficit 58 at the final departure of $p$. |
| 101 | 101 | 39 | Every choice preserving the single pair falls short of paying the proposed child 181. |

In each case only $x=p-6$ earns exactly $N$. Its translated label is 7 or 11 and already occurs once, so it creates an extra positive pair at 181. Dropping the one-pair restriction therefore permits exactness at $p$. Conversely, $x=4$ permits the exact second departure $181\to5$ when the supplier's exactness test is dropped. These are deletion witnesses in the stated two-count projection. The filler begins with 6 instead of the true next term 44; the projection permits intermediate departures that fail the source recurrence.

The [checker](translated.py) independently counts literal pairs on every free label up through $\max(s,p)+1$. Larger labels have the same zero contributions. [Four checked cases](translated.json). A universal second-visit exclusion would have to force a gap for every possible exterior history and supplier, including intervals with many undetermined positions.

A genuine return gives a positive control without changing either boundary value. The first and second visits to 126 occur at positions 183 and 215. Leave the value at position 208 undetermined and freeze every other position through its supplier 119 at 214. The exact supplier test permits only 14, 16, 39, 52 and 113 in that cell. They contribute respectively 1, 1, 3, 1 and 3 additional positive pairs at 126. Thus this supplier forces at least one new witness from the cell even with the actual value hidden. The true value is 113. Unrestricted filling can instead make the cell contribute zero. The existing fixed positions already protect this genuine return.
