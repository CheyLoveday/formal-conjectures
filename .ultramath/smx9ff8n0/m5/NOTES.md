# Erdős #939, r=4 — route E (ABC transfer / Pell–elliptic)

## Outcome

**No checked witness was found. No nonexistence, finiteness, or general coverage claim is made.** No Lean proof was produced, because there is no integer witness to certify (`Erdos939Sums 4` proof: NOT_RUN). No ABC-conjecture premise is used.

The main new scoped computation concerns an exact transfer
\[
A=d^2,\qquad B=4ab,\qquad C=c^2,\qquad c=a+b,\quad d=b-a.
\]
An exhaustive search over all seed pairs admitting this transfer, with seed bound `B=10^16`, found ten coprime powerful-sum seeds and none for which `d` was also powerful. Thus there is no witness in this specific transfer family within that domain.

## Primary sources actually fetched

All accesses below succeeded unless a failure is explicitly named. Download/access timestamp for the forum snapshot: 2026-12-04 UTC. No catalogue row source was used by this member, so there is no row-count or catalogue-exhaustiveness claim here.

1. Greg Martin and Winnie Miao, *abc triples*, Funct. Approx. Comment. Math. 55.2 (2016), 145–176, DOI 10.7169/facm/2016.55.2.2. Section 2.4 displays the transfer identities and the general binomial-split family.
   - URL: `https://personal.math.ubc.ca/~gerg/papers/downloads/AT.pdf`
   - Domain: `personal.math.ubc.ca`; retrieved PDF: `sources/martin-miao-abc-triples.pdf`
   - PDF SHA-256: `7c69d8d6a6c660a0e975526dd9e7b5622132c45bf95295ca357481e1b3de5c8b`
   - Local `pdftotext -layout` conversion: `sources/martin-miao-abc-triples.txt`, SHA-256 `04c6f35228cfb1412cce7ad191840c6e4dc9115bd6cd03226c2fb2c52d283574`.
   - Relevant source text is at local text lines 295–364, especially `(b-a)^2+4ab=c^2`, the cubic/degree-five identities, and the binomial family.
2. P. G. Walsh, *A question of Erdös on 3-powerful numbers and an elliptic curve analogue of the Ankeny-Artin-Chowla conjecture*, arXiv:2404.03970v1.
   - URL: `https://arxiv.org/html/2404.03970v1`
   - Domain: `arxiv.org`; snapshot: `sources/walsh-2404.03970v1.html`
   - SHA-256: `9a240fd61c694f661e2c45bf382d7c9aaf16110aed114cf2df42365d2b10d386`.
   - Theorem 1.1 and the displayed map from `E:Y^2=X^3-432p^2` are used only to generate candidates; every resulting integer identity was recomputed.
3. Erdős Problems discussion page for the exact Nitaj seed and current problem text.
   - URL: `https://www.erdosproblems.com/forum/thread/939`
   - Domain: `www.erdosproblems.com`; snapshot: `sources/erdos939-forum.html`
   - SHA-256: `7a2d7ff750b600c854c04eedeca45bbb4750c97007b1dfb6471aabfdb9dfc2b4`.
   - Nitaj's seed is independently recomputed below; no search bound quoted on this page is relied on for completeness.

No web request made by this member was refused. Sage's temporary directory was redirected inside this member directory for the documented runs.

## 1. Exact coefficient-lifted transfer

### Sufficient and exact seed condition

Take coprime positive `a<b` of opposite parity and put `c=a+b,d=b-a`. Then
\[
d^2+4ab=c^2.
\]
Assume:

* `4ab` is 4-full;
* `c` and `d` are 2-full (powerful).

Then all three output legs are 4-full. Indeed, `c^2` and `d^2` have prime exponents at least four. Also `gcd(d,a)=gcd(d,b)=1`, while `d` is odd, so `gcd(A,B)=1`. Positivity is immediate. If `A=B`, then `c^2=8ab`, impossible because the left side is odd and the right side even.Thus the output has two distinct positive coprime summands and a 4-full sum.

For one even and one odd seed leg, `4ab` is 4-full **iff** every odd prime has exponent at least four in its seed leg and the even leg has 2-adic valuation at least two. Therefore the complete bounded seed set is
\[
\mathcal L_B=\{n\le B:n\text{ is 4-full}\}
 \cup\{4m,8m\le B:m\text{ is odd and 4-full}\}.
\]
The second set supplies exactly valuations two and three at `2`; the coefficient `4` raises those to four and five. Seed values themselves need not be 4-full, which is intentional.

The smallest useful adverse/near-miss control is `(a,b,c,d)=(1,8,9,7)`: `4ab=2^5` and `c^2=3^4`, but `d^2=7^2` is not 4-full. The independent audit's output contains precisely this control.

### Exhaustion and filters

`transfer_lifted_seed_search.cpp` recursively chooses primes in increasing order and multiplies `p^e` for every `e>=r` allowed by the bound. Unique factorization proves that every `r`-full integer through the bound occurs exactly once. It is not a sampled perfect-power family.

The program:

1. generates every 2-full integer through `2B`;
2. inserts all of them into an exact open-addressed integer set and checks that the unique-key count equals the generated count;
3. generates exactly `\mathcal L_B`, sorts and deduplicates it;
4. visits every unordered pair `a<b` in that set;
5. rejects equal-parity pairs (even/even is non-coprime; odd/odd gives valuation exactly two in `4ab`);
6. for `p=3,5,7,11,13`, uses only the safe necessary conditions that `p` not divide both seed legs and that `p^2` divide `c` whenever `p` divides `c`;
7. tests exact set membership of `c` and `d`, and exact `gcd(a,b)` for every powerful-sum hit.

All arithmetic in this domain uses `uint64_t` for values through `2*10^16` and `unsigned __int128` for powers/products; there is no floating-point acceptance.

### Completed run and result

Command:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic \
  transfer_lifted_seed_search.cpp -o transfer_lifted_seed_search
./transfer_lifted_seed_search 10000000000000000 \
  results/transfer-lifted-seeds-B1e16.txt \
  >logs/transfer-lifted-B1e16.stdout 2>logs/transfer-lifted-B1e16.stderr
```
The retained log reports:

* seed bound `B=10^16`, sum bound `2B=2*10^16`;
* 306,940,679 distinct powerful integers through `2B`;
* 97,946 values in `\mathcal L_B` (including 73,699 4-full values);
* 4,796,660,485 unordered distinct pairs visited;
* 539,263,942 pairs surviving the proved local filters;
* 5,243 powerful-sum hits before the gcd test;
* 10 coprime opposite-parity powerful-sum seeds;
* **zero** with a powerful difference;
* maximum RSS 6,659,996 KiB and reported wall time 162.91 seconds.

The complete ten-row output is `results/transfer-lifted-seeds-B1e16.txt`; every final field `d_is_2full` is zero. The earlier stricter scans (`transfer_seed_search.cpp` and `transfer_2full_search.cpp`) are not needed for this conclusion. `verify_retained_seeds.py` independently fully factors every value in these ten rows and confirms `4ab` 4-full, `c` 2-full, `d` not 2-full, gcd, parity, and the transfer identity; see `logs/verify-retained-seeds.stdout`.

### Independent controls and audits

`audit_transfer_search.py` uses a different representation generator with exponents `(2,3)`, `(3,4,5)`, and `(4,5,6,7)`. Coverage follows by writing an exponent as `rq+s`, `0<=s<r`: if `s=0` use summands of size `r`; otherwise `q>=1` and(use `r(q-1)+(r+s)`). Every factorization exponent `e>=r` is therefore covered. Deduplication converts the representation list to an exact set.

At bound 200,000 it compares these sets with direct factorization of every integer:

| r | count | sorted-uint64-LE SHA-256 |
|---|---:|---|
| 2 | 886 | `4feaa2da468af5ebd31ec576d50c67ddef73c41984f8317d0c0ebc9ed7cba505` |
| 3 | 168 | `95f1c86814906a2db8931da78c7203d9e7703ffc468ee1311020f46fbb9d8649` |
| 4 | 72 | `4950fe69b39b205ecba68ec0d10e9644346903608cc7551404c39a253e90cbea` |

It also tests `2^e` for every `e=4,...,40`, the positive controls `1,16,81,2^4*3^5`, adverse controls `2,4,8,2^4*3^3`, and `(16,81,97)`, whose two summands pass but whose sum fails.

Finally, entirely unpruned Python scans at `B=10^8` and `B=10^10` reproduce the native retained seed lists exactly:

| B | liftable values | all unordered distinct pairs | retained coprime powerful-sum seeds | witnesses |
|---|---:|---:|---:|---:|
| `10^8` | 632 | 199,396 | 2 | 0 |
| `10^10` | 2,345 | 2,748,340 | 4 | 0 |

See `logs/audit-transfer-search.stdout`; it ends `ALL_AUDITS_PASS`.

## 2. Nitaj seed and published transfers

The exact seed is
\[
2^3 3^5 73^3+271^3=919^3,
\]
numerically `756249048+19902511=776151559`, with gcd one. All three are 3-full, not all 4-full.

The source's binomial-split formula is implemented as
\[
A=a^{n-k}\sum_{j=0}^k {n\choose j}a^{k-j}b^j,\qquad
B=b^{k+1}\sum_{j=0}^{n-k-1}{n\choose k+1+j}a^{n-k-1-j}b^j,
\]
so `A+B=(a+b)^n`. `nitaj_transfer_check.py` checks all 35 instances with `2<=n<=8` and `0<=k<n`.

* Every polynomial identity is checked with Python arbitrary-precision integers.
* 33 instances have an explicit bad prime with exponent below four found by trial division through `10^6`.
* The remaining `(n,k)=(7,3),(8,5)` instances are rejected after `factorint(...,limit=10^6)` plus an independent `isprime` test of the bad factor. For example, the first has `3076417^1` in `B`, and the second has `16134359582741957857^1` in `B`.
* The result is **35 exact rejects, zero unresolved**, for this family only.

`nitaj_extra_transfers.py` also checks the two separately displayed identities
\[
a^3(a+2b)+c^3(b-a)=b^3(2a+b),
\]
\[
27c^5(b-a)+a^3(3a+5b)^2(3a+2b)
=b^3(5a+3b)^2(2a+3b),
\]
after putting the smaller Nitaj summand first. The first has exact factors `53^1|A` and `2267^1|B`; the second has `gcd(A,B)=27` and `3^3||A`. Neither yields a witness. These are individual instances, not claims about every transfer of every 3-powerful triple.

## 3. Walsh elliptic seeds

SageMath 10.8 was available locally. For `E:Y^2=X^3-432p^2`, `walsh_transfer_search.sage` takes the first generator returned by `E.gens()` and multipliers `p` and `3p`. From `Q=(u/d^2,v/d^3)` it computes
\[
t=\frac{36pd^3+v}{6ud},\qquad s=\frac{36pd^3-v}{6ud}.
\]
It verifies equal denominators, writes `t=x/z,s=y/z` in lowest terms, and checks exactly `x^3+y^3=pz^3`, `gcd(x,y)=1`, and `p|z`. Signs are then rearranged into a positive coprime 3-full identity `a+b=c`.

For each seed the program checks the nine binomialSplit instances `2<=n<=4` (but does not fully factor arbitrary thousand-digit survivors). It uses exact bad-prime certificates below `1000` for rejection. Lack of a small bad prime is labelled `UNRESOLVED_CANDIDATE`, never a negative or a witness.

### Scope and residuals

At `p<=31`, using only the first returned generator and multiplier set `{p,3p}`, there were ten admissible seeds and hence 90 binomial-split instances. The initial run retained eight candidates and rejected 82 structurally or by exact valuation. The separate resolver searched to `10^6` on the `p<=17` candidates and certified three more rejects. Consequently the combined ledger is 85 rejected and **five unresolved**, not “90 failures”:

| `(p,multiplier,n,k)` | status |
|---|---|
| `(7,21,4,1)` | no bad prime through `10^6`; both cofactors composite and not perfect powers |
| `(17,17,4,1)` | no bad prime through `10^6`; both cofactors composite and not perfect powers |
| `(31,93,2,0)` | no bad prime below `1000` only |
| `(31,93,3,0)` | no bad prime below `1000` only |
| `(31,93,4,0)` | no bad prime below `1000` only |

The last three have over 111,000 decimal digits per leg. Expansion was stopped rather than confuse unfactored large cofactors with completed negative checks. Exact candidate integers and statuses are in `results/walsh-transfer-candidates-p31-k1.txt`, `results/walsh-transfer-candidates-p17-k1-resolved-to-1000000.txt`, and their logs.

The first untested elliptic families include the other returned generator(s) and their combinations, `p=37`, further multiples, binomial degree `n>=5`, and complete factorization of the five unresolved candidates. The first untested coefficient-lifted native seed bound is any bound strictly above `10^16`; no partial scan beyond that bound is claimed.

## Reproduction and limitations

Compiler/interpreter records: GCC 16.2.0, Python 3.12.14 / SymPy, SageMath 10.8. `reproduce.sh` rebuilds native code and reruns the small audits and Nitaj checks; the exact main large command is above. The large native scan is not silently presented as one of the small reproduction steps.

There is **no exact witness identity, full factorization, radical, quality, or Lean certificate to report**. Those checks are `NOT_RUN`, not failed assertions. No catalogue completeness result from another board member was used as a premise. The main conclusion is exclusively the proved, enumerated transfer family at `B=10^16`; all other Walsh/elliptic, Pell, and arbitrary 4-full families remain untested outside their stated scopes.
