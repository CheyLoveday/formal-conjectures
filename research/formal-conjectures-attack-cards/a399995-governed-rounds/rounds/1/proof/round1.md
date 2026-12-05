# Round 1 · the exact strip left by a failing record

Let $a_1=a_2=0$, $a_3=1$, with each later term counting the unordered pairs of distinct prefix positions that sum to the preceding term. Let $Q_t(s)$ be this total pair count and $R_t(s)$ its positive-positive part. Let $D_t$ and $M_t$ be the number of distinct positive labels and the maximum through time $t$.

## The crossing identity

Suppose $w=a_{t+1}>M_t$ and $M_t<s\le w$. All positive labels lie in $[1,s-1]$. Partition these integers into unequal complementary slots $\{u,s-u\}$ and a possible midpoint. Write $E$ for the number of slots with both labels absent, $X$ for the sum of $c_t(u)c_t(s-u)-1$ over slots with both labels present, $H=\binom{c_t(s/2)}2$ for the even midpoint contribution (zero for odd $s$), and $I=1$ if $s$ is even and its midpoint is absent (zero otherwise). Set $K=E+X+H+I$.

If $L=\lfloor(s-1)/2\rfloor$ and $N_i$ counts the slots containing $i$ distinct labels, then $L=N_0+N_1+N_2$. If $m$ denotes a present midpoint, $D_t=N_1+2N_2+m$. Subtracting gives $N_2=D_t-\lfloor s/2\rfloor+E+I$. Each complete slot supplies one pair and its excess, and midpoint pairs have their own indices. Hence
$$
R_t(s)=Q_t(s)=D_t-\lfloor s/2\rfloor+K.
$$

For the record gap $g=2D_t-w$, the condition $R_t(s)\le q$ is therefore **equivalent** to
$$
w-s+(s\bmod 2)+2K\le 2q-g.
$$
Thus a record whose gap is below seven leaves at most the last $7-g$ integer levels to examine for the four-pair test, intersected with $(M_t,w]$. Empty slots and unequal-pair multiplicity may protect even those levels. At $g=6$ only $s=w$ even with $K=0$ can have at most three pairs. An odd offset cannot saturate this boundary. For example, the positive histogram $\{1,2,3,4,5,6,7,8\}$ at $s=w=10$ has $D=8$, $K=0$ and three pairs. This last example tests the endpoint algebra only.

## An exact condition at a later departure

For a visit to $s$ at position $j\ge t+1$, let $B=R_j(s)-R_t(s)$. Its nonnegative summands are $c_{i-1}(s-a_i)$ for $t<i\le j$ with $0<a_i<s$. Each positive pair is born at its later position, including a midpoint pair if there is an earlier equal label. Neither the crossing value $w\ge s$ nor the final arrival of $s$ contributes. On visit number $r$, the output is $2r+R_j(s)$, by the two initial zeros.

Consequently this particular departure outputs 5 exactly when either $r=1$, $q=3$ or $r=2$, $q=1$, and
$$
w-s+(s\bmod 2)+2(K+B)=2q-g.
$$
The crossing is the unique first record reaching $s$. The equality uses one prefix continued to the specified visit. A sum may remain unvisited forever, or acquire additional pairs before its next visit. A failed crossing test alone supplies neither the visit nor the equality.

The 64-term prefix avoids 5, has maximum 47 and has at least four total pairs at every target $2$ through $47$. Any subsequent visit to such a label adds at least two further zero pairs relative to the frozen prefix. Every positive parent outputs at least two, so the sole 1 at position 3 never reappears. Thus any first future 5 has a parent $s>47$ covered by the displayed characterization. A universal proof still needs to exclude the displayed equality at true departures in the strip. An identical crossing argument for 9 uses $r=1,2,3,4$ and $q=9-2r$. We used 5 as the live proof target.

## Controls

`python3 -B round1_checks.py` compares the crossing identity and the equivalent strip inequality with an explicit enumeration of position pairs on 7,509 histogram/target combinations. Controls include an absent even midpoint, three identical midpoint labels, an odd target with excess and an empty domain. The code independently regenerates the first 80 terms. At the genuine record $a_{80}=61$, the support term is 13, two unequal slots are empty, and multiplicity supplies 32 additional pairs. The exact count is 47. The finite controls and the identity leave source reachability open.
