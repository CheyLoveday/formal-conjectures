# What must fail at a last step of degree 23?

Take $h>0$, $6\mid h$, $H=6h^3$, $L=H-1$, $S=2H-1$ and $v_{23}(L)=1$. For odd $m=2j+1$ put $Q_m=U_j-U_{j-1}$ with $U_{-1}=0$. Write $F=Q_{23}(S)$ and $G=Q_{23}(-S)$. By the [Chebyshev identities](../../round3/pell-and-local.md) the two consecutive integers are
$$
N=L G^2,\qquad N+1=H F^2.
$$
They solve the ordered question if and only if both conditions below hold for this same $h$.

* $L=23 b^3 t^2$ for positive squarefree $b$ and positive $t$ with $23\nmid bt$.
* Every prime dividing $F$ occurs at least twice.

Indeed $Q_{23}(1)=1$ and $Q_{23}(-1)=-23$. Thus $F$ is prime to $HL$ and $\gcd(G,L)=23$. By differentiating the recurrence, $Q'_{23}(-1)=23(23^2-1)/12=1012$, so $23^2\mid G+23$ and $v_{23}(N)=3$. Every other prime already dividing $L$ keeps its exponent. New lower primes have sufficient depth. Extract three copies at each odd exponent outside 23, and place each remaining pair in $t^2$. This gives the first condition uniquely. Conversely the condition supplies all those depths. On the right, $H$ is cube-full and each prime of $F$ has final depth twice its depth in $F$. A counterexample to the proposed exponent-one conclusion with the **whole** first condition would therefore settle #366 positively.

## Corrected fixed-base argument

The [frozen short audit](../../closure-followup/round1/argument.md) lost several mathematical symbols. Its bytes are unchanged. For any integer $H>1$ and odd $m$ we have $Q_m(-1)=(-1)^{(m-1)/2}m$. If a new odd upper prime $q$ first appears at odd degree $d>1$, then
$$
2d\mid(q-1)\ \text{or}\ 2d\mid(q+1),\qquad q\ge5.
$$
Indeed a root of $w^2-2Sw+1$ has order $2d$ and Frobenius sends it to itself or its inverse. The odd upper indices containing $q$ are exactly the odd multiples of $d$. The [valuation formula](../../p23/integral-descent/round5/propagation.md) shows that a depth-one arrival in the connector at $d\mid m$ needs $q\mid m/d$. An inherited odd deficiency requires its prime in the degree, and a dyadic deficiency persists. Every successful odd degree thus contains every prime obtained by adjoining these shallow primes on squarefree products of already compulsory primes. Conversely, if that set is finite and there is no dyadic obstruction, use its squarefree product. Every new first index dividing that product is itself squarefree. Every required repair prime exceeds its own first index, so the product repairs all deficiencies. The empty product is allowed. A temporarily stationary finite prefix does not decide termination.

## Controls and custody

The original second reservation is event four of the parent checkpoint with 18 events. Its return was reviewed. This campaign uses a separate allocation. [Direct final-trace calculation](transfer.py) · [Exact depths](transfer.json) · [Independent factorisations](independent-transfer.jsonl)

At $h=6543204$ the prime 47 has depth two in $F$ and its square accounts for the cubic residue class of $F$ modulo 9. Two inherited lower primes still have depth one. At $h=7983627804498836910420$ the same deep 47 occurs, but 137 has depth one in $F$ and six inherited lower primes still fail. These examples defeat the inference from a designated noncube label to exponent one. Neither satisfies the full antecedent.
