# What a fixed congruence panel can see

Let $M$ be any fixed positive modulus and write its prime-power factors. Include 2 and 19 in the panel even if they do not already occur. Choose a fresh prime $\rho>3$ away from the panel. By CRT and Dirichlet choose a prime $h$ satisfying

- $h\equiv1\pmod{\ell^{\max(2,v_\ell(M))}}$ for every panel prime $\ell\ne19$,
- $h\equiv20\pmod{19^2}$,
- $h\equiv1+\rho\pmod{\rho^2}$.

Each chosen class is a unit. Put $H=h^3$, $L=H-1$, $S=2H-1$. Then $H$ is odd, cube-full and nonsquare. Its only prime is a nonzero quadratic residue modulo 19. For every other panel prime except 19, $L$ is divisible by its square. At 19 the identity $h^3-1=(h-1)(h^2+h+1)$ gives $v_{19}(L)=1$. The same identity gives the deliberate failure $v_\rho(L)=1$. The ordinary Pell radicand is the squarefree part of $S^2-1$ and is greater than one. An even index for $S$ would give $S=T_2(x)=2x^2-1$ and $H=x^2$, a contradiction. Its index and that of $T_{19}(S)$ are odd.

At the non-19 panel primes, $Q_{19}(S)\equiv1\pmod{\ell^{v_\ell(M)}}$. At 19 the unit root $z\equiv1\pmod{19}$ of $z^2\equiv Q_{19}(S)$ is simple and lifts to every power of 19. Apply CRT to these roots, taking residue 1 away from 19, and apply Dirichlet again. Arbitrarily large prime $z\equiv1\pmod{38}$ satisfy $z^2\equiv Q_{19}(S)\pmod M$. In particular the squarefree and prime-label conditions on $z$ hold over the integers. The inputs can be chosen with $z^2>Q_{19}(S)$, exhibiting failure of the integer equation. Each finite panel has such controls. Their seeds may depend on the panel. [Dirichlet’s theorem](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec18.pdf#page=1)

For the concrete panel $8,9,37,19^3$, the accompanying standard-library program chooses the first primes in explicit progressions, verifies primality by trial division, and checks the original Pell trace identity $(S+1)Q_{19}(S)^2=T_{19}(S)+1$. Here the off-panel defect is 5 and the direct integer check gives $Q_{19}(S)\ne z^2$.
