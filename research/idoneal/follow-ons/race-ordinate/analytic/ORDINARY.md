# What happens at a tie in the ordinary race

The weight derivative gives a statement about the actual prime counts at each sufficiently large argument. Under the analytic hypotheses of the [weighted-race proof](README.md), put $D(x)=\pi(x;4,3)-\pi(x;4,1)$. For all sufficiently large real $x$,

$$
1.844432020
< \frac{\log x}{\sqrt{x}}\int_2^x D(t)\frac{dt}{t}
< 2.155567980.
$$

Thus whenever the two classes are tied at such an $x$, the product of the $1\bmod4$ primes up to $x$ exceeds the product of the $3\bmod4$ primes by a factor greater than $\exp(1.844432020\sqrt{x}/\log x)$. The conclusion concerns the sizes of the primes at a tie. The existence of the logarithmic density of the strict ordinary lead still requires a separate argument.

1. Write $b=1/2$, $a=b+\theta$, $y=\log x$ and $f_a(y)=y e^{-ay}D_\theta(e^y)$ as in the weighted-race proof. Differentiate the actual finite sum at each $x$. The exact result is

   $$
   -\partial_a f_a(y)=y e^{-ay}\int_{\log 2}^y D_\theta(e^v)\,dv
   =\int_{\log 2}^y e^{-a(y-v)}\frac{y}{v}f_a(v)\,dv.
   $$

2. Let $J$ be a compact subinterval of $a>0$. The proof of the Abel estimate in [§1](README.md#1-identify-the-arithmetic-family-on-a-common-group) is uniform on $J$. Indeed $|a-b|$ is bounded, all kernels are majorized by $e^{-\min(J)t}$ for $t\ge0$, and their zeroth and first moments are uniformly bounded. Thus $h_a=h-(a-b)k_a*h$ has uniformly bounded Stepanov norm, and the essential error in $f_a(v)-h_a(v)$ for large $v$ is $O_J(1/v)$. In the last integral of step 1 replace $f_a$ by $h_a$ and $y/v$ by one, splitting at $v=y/2$. The earlier part is exponentially small up to a polynomial in $y$, and the later part costs $O_J(1/y)$. The resulting identity holds for every sufficiently large $y$ because it is an integral identity and individual point values of the integrand do not affect it.

3. The Fourier coefficients of $k_a*h_a$ give the uniformly and absolutely convergent expression

   $$
   -\partial_a f_a(y)=\frac{b}{a^2}
        +\sum_{\gamma\in\Lambda}\frac{m_\gamma e^{i\gamma y}}{(a+i\gamma)^2}
        +O_J(1/y).
   $$

   Here $\Lambda$ comprises both signs and excludes zero. Indeed convolution gives the stated multipliers, and the series is absolutely summable uniformly for $a\in J$. Its continuous sum equals the convolution as a Stepanov almost-periodic function by uniqueness of its Fourier coefficients. Convolution is continuous by translation continuity for the kernel and uniform unit-interval bounds. At $a=b$ the mean is 2 and the sum of absolute values is strictly below $0.155567980$, by the signed linear-multiplicity bound in the [previous packet](../inputs/round2.zip), member `variance/receipt.json`. The strict gap absorbs the error for all sufficiently large $x$. Finally, expand the integral as $D(x)\log x-\sum_{p\le x}\epsilon_p\log p$, where $\epsilon_p=1$ on class 3, $-1$ on class 1 and zero at 2. This gives the claimed product inequality.

There is also an ordering of the weighted races at a common argument. For $1/2\le a\le 1.79$ the absolute series in step 3 is at most $0.155567980$, which is smaller than $1/(2\cdot 1.79^2)$. For $0<a\le1/2$, using $|\gamma|>6$ bounds the absolute series by $(36+1/4)0.155567980/36<0.157$, while $b/a^2\ge2$. Thus on each compact subinterval of $0<a\le1.79$, for all sufficiently large $x$ the normalized actual count $f_a(\log x)$ strictly decreases in $a$. The strict lead sets there are nested in the direction of decreasing weight. This places the ordinary race between nearby actual races even on arguments where it is tied. Opposite one-sided limits of their densities can still differ.

Suzuki treats logarithmic smoothing of von Mangoldt sums in variants of Chebyshev's conjecture. Here the integrand is the unweighted difference of ordinary prime counts. The specific estimate follows from the previously available Stepanov formula and total absolute coefficient bound. [Suzuki](https://link.springer.com/article/10.1007/s11139-025-01238-9)

The [control](at_ordinary.py) checks the rational derivative margins and compares prime products as integers at all nonempty ties just after a prime through 500,000. Consecutive integers up to the next prime share those products. That finite comparison checks the orientation of the product inequality.
