# Round 3 · use the actual row that supplied an endangered parent

Let positive parent $p$ at position $t$ emit $s=a_{t+1}>47$. On its $j$th visit, its true earlier children $z_i$ occurred at times $t_i+1\le t$, $1\le i<j$. Write $c_t$ for frequencies through $t$ and $R_t(p)$ for positive-positive pair counts. Then the distinct gaps are
$$
d_i=s-z_i=2(j-i)+R_t(p)-R_{t_i}(p)>0 .
$$
For each such $i$ take the unordered slot $\{z_i,d_i\}$, count it **once per distinct slot**, and assign $c_t(z_i)c_t(d_i)$ when the labels differ and $\binom{c_t(z_i)}{2}$ when they coincide. Their total $W_t(p,s)$ is a lower bound for $R_t(s)$, as every counted pair is already present and has one unique unordered value slot. For $d_i<s/2$ the larger value is $z_i$, so these selected slots are automatically distinct. Four pairs protect every departure from $s$ at or after this arrival against 5. Eight protect it against 9 as well. If two consecutive return intervals had zero positive-pair births at $p$, the last two gaps are 2 and 4. Each complement already occurs at least twice by position 64. The two distinct slots therefore supply four pairs for every such arrival after the seed.

## A whole class of true arrivals

Exactly one 1 occurs, at position 3, since every later positive parent has two zero partners. Hence $R_t(2)=0$, and the $j$th departure from 2 is $s=2j$. For $j\ge3$ its immediately preceding child was $s-2=2j-2>2$ and occurred by $t$. At that time $c_t(2)=j$. Its one unequal slot with complement 2 therefore gives
$$
R_t(2j)\ \ge\ j .
$$
This applies to every actual departure from 2 of the stated rank, even when its child had previously occurred. At that arrival and every subsequent visit, $2j$ cannot emit 5 for $j\ge4$, or 9 for $j\ge8$. In particular every $s>47$ supplied by 2 is protected from then on. The claim is conditional on such a departure occurring; the sequence need not visit 2 infinitely often.

## When the second visit to a large parent could emit 5

Suppose $y>47$ first occurs at $i$ after the 64-term seed, and produces 5 on its second visit at $k$. Its first child is $h=2+R_i(y)\in\{2,3\}$. Since $h<y$, $k\ge i+2$. Its forced grandchild at $i+2$ is
$$
e=\begin{cases}
2(c_i(2)+1),&h=2,\\
2(c_i(3)+1)+c_i(2),&h=3.
\end{cases}
$$
The second line uses $R(3)=c(1)c(2)=c(2)$. Extend $c_i(u)$ by zero for $u\le0$. The births due to these two forced arrivals are exactly
$$
b_2=c_i(y-h)+c_i(y-e)+\mathbf1_{h+e=y}.
$$
Here the last term accounts for the pair of *new positions*. This formula also holds at coincidences and when $e\ge y$. Since $R_k(y)=1$, later births must total $3-h-b_2\ge0$. For $h=3$ every birth from the first visit onward must vanish. For both values of $h$ the seed contains $h$, so by $k$ it occurs at least twice. Necessarily $c_k(y-h)=0$, as one complementary value would already give two pairs. If $h=3$, $0<e<y$ and $2e\ne y$, then $y-e$ must be absent through $k$. An earlier occurrence would pair with the new $e$, and a later occurrence would pair with that same position. When $2e=y$, the corresponding conclusion is $c_k(e)=1$, with its sole occurrence at $i+2$.

There is a further restriction for $h=2$. Let $m=c_i(2)\ge2$. Every even $2,4,\ldots,2m$ has already occurred by $i$, as the child of the corresponding visit to 2. The first visit to $y$ has $R_i(y)=0$. Unequal pairs of those even labels realize every even target from 6 through $4m-2$: the integer sums $a+b$, $1\le a<b\le m$, fill $[3,2m-1]$. Hence an **even** $y>47$ on this branch satisfies $y\ge4m$. If $y=4m$, the arrival of $e=2m+2$ pairs with $2m-2$ and spends the entire allowance of one birth. The latter label must have multiplicity exactly one by $i+1$ and all later births before the second visit must vanish. For odd $y>47$, the frozen odd label 47 and the even labels rule out every odd $y$ from 49 through $47+2m$, giving $y\ge49+2m$. The row-2 arrival theorem also excludes an immediate second visit $e=y$ when $h=2$.

## Genuine controls and surviving cases

On the Irvine prefix through 16,384, examine transitions from $t\ge64$ landing at $s>47$ on its first or second visit. The full incoming-row slot test gives four pairs on 1,958 of 8,700 first arrivals and 1,156 of 4,772 second arrivals. Only five and three respectively had both immediately preceding debts zero. For the first arrival at 55 (position 76), parent 46 had earlier children 44 and 48. Gaps 11 and 7 supply two pairs each. At the first arrival at 85 (position 108), parent 67 had children 68 and 83. They supply only three pairs, even though the full count at 85 is 64. An argument using the incoming row alone at every first visit fails on the actual sequence.

For a genuine first-visit output of 5, $s$ would have to survive both the crossing test of Round 1 at its visit and the incoming-row test $W_t(p,s)\le3$, with exactly three positive pairs in all. For a second-visit output it must have exactly one, both incoming rows at its two arrivals give at most one, and its intervening forced children must satisfy the preceding budget. Those conclusions allow arbitrarily large candidate parents. A uniform exclusion of these two source cases remains open.

`python3 -B round3_checks.py PATH_TO_IRVINE_GZIP` authenticates the table and reproduces the panel using exact row slots. It also checks the two-arrival birth formula on 11,520 positive-word controls and the even sum intervals at 73 endpoint sizes. These are local proof and finite replay results.
