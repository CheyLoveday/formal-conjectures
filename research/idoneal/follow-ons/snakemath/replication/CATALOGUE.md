# Catalogue audit for class-group exponents at most eight

The eight signed-discriminant tables contain **4,251 distinct imaginary quadratic orders**. Exactly **1,555** are maximal orders, one for each of the 1,555 fields in the Elsenhans–Klüners–Nicolae catalogue. The remaining 2,696 are nonmaximal. On 2 December 2026 a fresh download of all eight tables and the field catalogue matched every common signed discriminant and its full invariant-factor tuple. A separate PARI/GP 2.17.3 calculation reproduced the group structure and maximality for each of the 4,251 inputs. [Ross’s order tables, pinned revision](https://github.com/erick-ross/research-data/tree/119301b8bcae42a891062d4877b77b6dbc8e820f/class-groups-small-exp) · [Authors’ field catalogue](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/Imaginary_quadratic_fields_with_small_exponents.txt)

| Exact exponent | All orders | Fields | Nonmaximal orders | Largest order $\lvert D\rvert$ | Largest field $\lvert D\rvert$ |
|---:|---:|---:|---:|---:|---:|
| 1 | 13 | 9 | 4 | 163 | 163 |
| 2 | 88 | 56 | 32 | 7,392 | 5,460 |
| 3 | 29 | 17 | 12 | 4,027 | 4,027 |
| 4 | 485 | 203 | 282 | 887,040 | 435,435 |
| 5 | 31 | 27 | 4 | 37,363 | 37,363 |
| 6 | 1,236 | 432 | 804 | 43,522,752 | 5,761,140 |
| 7 | 40 | 33 | 7 | 118,843 | 118,843 |
| 8 | 2,329 | 778 | 1,551 | 1,723,802,080 | 430,950,520 |
| **Total** | **4,251** | **1,555** | **2,696** | | |

At exponent seven there are 38 cyclic groups of order seven. Of these, 31 occur for fields and seven for nonmaximal orders with discriminants $-284,-343,-604,-892,-1372,-1852,-1948$. Both noncyclic groups are $C_7\times C_7$ and are fundamental, at $D=-63499,-118843$. Thus 40 orders of exponent seven include two of class number 49. [Pinned Table 7](https://raw.githubusercontent.com/erick-ross/research-data/119301b8bcae42a891062d4877b77b6dbc8e820f/class-groups-small-exp/Table-7.txt) · [Conductor argument for the nonmaximal orders](../../orders/ORDERS.md)

## Source and arithmetic checks

Aiken, Ross, Shvydkoy and Xue cite Ross’s data repository as reference 9. The raw files at Git commit `119301b8bcae42a891062d4877b77b6dbc8e820f` were parsed by discriminant and again by group. Each file is internally duplicate-free, its two representations agree, and its discriminants are disjoint from the other seven files. The positive exponent of each listed finite abelian group is the least common multiple of its cyclic factors, with value one for the trivial group. The Paderborn field file has 40,034 bytes and SHA-256 `fac4beaef3848afb3311eea6037d457e7c98fffd0aed0fa0cdebd6418c68773d`. Its list of fields agrees for each exponent separately. [Paper and reference 9](https://arxiv.org/pdf/2605.26020v1#page=13) · [Field catalogue index](https://math.uni-paderborn.de/en/ag/ca/research/exponent/exponent0)

The freshly fetched files for exponents six and seven agreed byte for byte with the workspace inputs from which `listed-orders.json` was constructed. Their SHA-256 digests agree with the two `upstream_sha256` values in that JSON. Splitting each ordered author list by fundamental status reproduced both local arrays in their original order. The JSON itself has SHA-256 `5d1f5c1754163fa3522f3dd58c065a8889b8101ae5bd1ca34f42477085c23375`. [Local catalogue projection](../listed-orders.json)

| Raw file | Bytes | SHA-256 |
|---|---:|---|
| [Table-6.txt](https://raw.githubusercontent.com/erick-ross/research-data/119301b8bcae42a891062d4877b77b6dbc8e820f/class-groups-small-exp/Table-6.txt) | 20,278 | `4ad98dad1f21f4622da3e477f625554674e9127c1dfedf40862142263631b1fe` |
| [Table-7.txt](https://raw.githubusercontent.com/erick-ross/research-data/119301b8bcae42a891062d4877b77b6dbc8e820f/class-groups-small-exp/Table-7.txt) | 650 | `fc49ae0646ba19f1a5c9b05ec9e5fd32f5ef3e77290265f2bcf6bed194f43328` |

For the independent arithmetic check, the GP expression `[isfundamental(D),quadclassunit(D).cyc]` was evaluated for every signed discriminant. The invariants were compared in the reverse of Ross’s increasing-factor order. Every full tuple and every fundamental flag agreed. The retained project checker can separately reproduce the maximality and exponent checks on all 1,276 members of the two residual tables. [Project checker](../check_list.py)

## Replay the full catalogue

From this directory, Python 3.9+ and PARI/GP on the command path suffice. The following command downloads all nine source files, verifies the pinned SHA-256 for each, checks the two retained projections, and recomputes the full invariant tuples and fundamental-discriminant flags. The retained JSON records the PARI version, input hashes, counts and row coverage. [Standalone checker](check_full_catalogue.py) · [Retained output](full-catalogue.json)

```sh
python3 -B check_full_catalogue.py > /tmp/idoneal-full-catalogue.json
cmp /tmp/idoneal-full-catalogue.json full-catalogue.json
```

For a fully offline run, supply a directory containing `Table-1.txt` through `Table-8.txt` and `Imaginary_quadratic_fields_with_small_exponents.txt`. On PARI/GP 2.17.3 the download and offline runs produced identical bytes. A different PARI version changes the version field in a successful report.

```sh
python3 -B check_full_catalogue.py --input-dir /path/to/source-files > /tmp/idoneal-full-catalogue.json
```

## Completeness and prior work

Elsenhans, Klüners and Nicolae's 2020 journal article gives the field census through $|D|\le3.1\cdot10^{20}$ in Theorem 1. Its Theorem 2 makes exponents one through five and eight globally complete under ERH. Aiken et al.'s May 2026 preprint already gives the order totals above and an ERH completeness statement at the other six exponents. Its Theorem 1.3(5)–(6) requires excluding two additional intervals of **fundamental** discriminants at exponents six and seven. The authors of the original field census also supply the fixed-least-split-prime norm algorithm through $q=197$. [Journal article](https://doi.org/10.4064/aa180220-20-3) · [Order theorem](https://arxiv.org/pdf/2605.26020v1#page=3) · [Original norm algorithm](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/Exponent/smallest_split_fixed.c)

The local argument uses Yu’s sharper least-split-prime bounds under its RH hypotheses and excludes all remaining prime branches by finite trace sieves. Combining this exclusion with the published field census and the preprint’s reduction yields the conditional global totals. Membership and these exact totals as table counts predate the local work. The local work supplies the two remaining exclusions. PARI verifies individual table entries. Focused searches on the two exponents and largest discriminants also located a manuscript proving an effective finiteness assertion for fixed exponent whose §16 explicitly leaves these numerical lists open. The searches establish no priority claim. [Yu, Theorems 1 and 5](https://zenodo.org/records/24658307) · [Exponent six](../e6-arithmetic/README.md) · [Exponent seven](../e7-arithmetic/README.md) · [Finiteness comparison, §16](https://hub.valency.io/works/W_3drjq8uk_v1)
