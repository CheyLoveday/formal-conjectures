# The two predecessor marks through $10^{18}$

A left defect at 19 requires the positive integers $L=H-1$ and $H$ to satisfy three conditions. Every prime in $H$ has exponent at least three. The exponent of 19 in $L$ equals one. The integer $L/19$ is powerful, meaning every prime exponent is at least two. These conditions are necessary for the specified last step, with any parity of the index.

**There is no such $H$ in $2\le H\le10^{18}$.** Of the 4,480,252 cube-full integers in this interval, 285,329 are 1 modulo 19. Exactly 270,299 of them have 19-adic depth one in $H-1$. None has a powerful cofactor. Consequently the remaining odd traces satisfy $S=2H-1\ge 2\cdot10^{18}+1$.

## Producer

Every cube-full integer has a unique expression $H=a^3b^4c^5$ with $a\ge1$ and $b,c$ coprime and squarefree. For a prime with exponent $e\equiv1\pmod3$, remove four and include the prime in $b$. For $e\equiv2\pmod3$, remove five and include it in $c$. All remaining exponents are nonnegative multiples of three. Primes of $a$ are free to occur in $b$ or $c$. The code takes integer roots at each nested bound, applies the exact congruences and asks PARI/GP's exact integer predicate `ispowerful` for each remaining cofactor. At $H\le1000$ it checks the enumeration against direct trial division over every integer.

## Independent inverse

A second program instead fixes $u=\prod p^{\lfloor v_p(H)/3\rfloor}\le10^6$. Each prime dividing $u$ receives a leftover exponent independently in $\{0,1,2\}$. The product of these leftovers times $u^3$ is $H$ and completely determines the exponents. The inverse uses a smallest-prime-divisor sieve for $u$. For each selected cofactor $m=(H-1)/19$ it uses trial division. An encountered prime of exponent one rejects $m$. As soon as the next untested prime exceeds the cube root of the remaining integer, that remainder has at most two prime factors with multiplicity and is powerful precisely when it is a perfect square (including 1).

Both programs produce identical counts and the same sorted list of all exact-depth upper halves. Its SHA-256, taking one decimal integer and a line feed per row, is `6062df12b7e8a7b6b4a6183cffda1ea1e3c44c633a21fc391b97adc4aa9fb4b9`. The two powerful predicates return empty winner lists. At the different defect prime 7, $H=64$ passes both marks since $63=7\cdot 9$. At 19, $H=343=7^3$ passes the right mark and exact depth, while $(343-1)/19=18$ fails at 2. In the other direction, $H=20$ passes both left tests and fails the right mark. The cube $362^3$ lies in the congruence class $1\pmod{361}$ and must be omitted from the exact-depth list.

From this directory, run `python3 height.py` with PARI/GP on PATH. The standalone second replay uses a C++17 compiler. Write its candidate list to scratch.

```sh
out=$(mktemp -d)
c++ -std=c++17 -O2 height_inverse.cpp -o "$out/height_inverse"
"$out/height_inverse" 1000000000000000000 "$out/candidates.txt"
shasum -a 256 "$out/candidates.txt"
```

The square connector, Pell index and primality labels were never needed for this height exclusion. The [elliptic argument](../round2/argument.md) separately excludes a square connector at every height on the left-defect progression.
