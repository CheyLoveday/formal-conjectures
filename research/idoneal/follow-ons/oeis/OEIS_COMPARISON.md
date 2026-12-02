# Six OEIS multiplicity tables

All 224 terms in the pinned six OEIS entry texts agree with the global census through multiplicity 500. Across their longer downloadable tables, all 751 terms within that census agree. The tables and entry texts repeat many of the same values. Each index $k$ counts representations of positive $n=ab+ac+bc$ by sorted positive integers, with equal coordinates permitted only in the weak columns. [Global census and proof](../multiplicity/README.md) · [Census through 500](../multiplicity/census500.csv)

| OEIS | Quantity | Entry indices | Download indices | Download compared with census |
|---|---|---:|---:|---:|
| [A094376](https://oeis.org/A094376/b094376.txt) | Strict minimum | 0–48 | 0–826 | 0–500 |
| [A094377](https://oeis.org/A094377/b094377.txt) | Strict maximum | 0–45 | 0–45 | 0–45 |
| [A094378](https://oeis.org/A094378/b094378.txt) | Strict population | 0–25 | 0–25 | 0–25 |
| [A094379](https://oeis.org/A094379/b094379.txt) | Weak minimum | 0–50 | 0–125 | 0–125 |
| [A094380](https://oeis.org/A094380/b094380.txt) | Weak maximum | 0–25 | 0–25 | 0–25 |
| [A094381](https://oeis.org/A094381/b094381.txt) | Weak population | 0–25 | 0–25 | 0–25 |

An independent direct enumeration establishes **every published minimum** in the two downloads. Starting at $n=1$, for each fixed $a,b$ the checker counts the arithmetic progression $ab+(a+b)c$, starting at $c=b+1$ in the strict case and $c=b$ in the weak case. It checks the first occurrence of each multiplicity through $n=489851$ for strict triples and $n=12224$ for weak triples. The upper limits are the largest claimed minima in the downloads. Hence the enumeration certifies all 827 strict minima, including the 326 beyond $k=500$, and all 126 weak minima. [Checker](compare_oeis.py)

A separate progression sieve agreed with **all 1,506 cells** of the census through 250 when counting $1\le n\le5916073$, the largest reported endpoint. The global exclusion of integers beyond this interval for these maxima and populations uses the class-number proof. The census through 500 used for the OEIS comparison has SHA-256 `57732a4dd628ac532e38a6823b70a5cf5893f5283f2ef809c1c5f50bccad569a`. The 250 CSV used for the progression sieve has SHA-256 `06e88d824534b28de0e18f63704892712aaa4ccf4fe30689579ccddecd56216c`. [Independent finite checker](check_census_review.py) · [Class-number argument](../multiplicity/README.md)

## Reproduction

The entry comparison uses the OEIS data repository at revision `5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7`. The downloads were retrieved on 2 December 2026. [OEIS entry source directory](https://github.com/oeis/oeisdata/tree/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A094)

```sh
data_dir=$(mktemp -d)
for seq in 094376 094377 094378 094379 094380 094381
do
  curl -fsSL "https://raw.githubusercontent.com/oeis/oeisdata/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A094/A$seq.seq" -o "$data_dir/A$seq.seq"
  curl -fsSL "https://oeis.org/A$seq/b$seq.txt" -o "$data_dir/b$seq.txt"
done
python3 research/idoneal/follow-ons/oeis/compare_oeis.py research/idoneal/follow-ons/multiplicity/census500.csv "$data_dir" "$data_dir"
python3 research/idoneal/follow-ons/oeis/check_census_review.py research/idoneal/follow-ons/multiplicity/census250.csv
```

| Download | SHA-256 |
|---|---|
| b094376.txt | `b3c627f726b22c36b356aae0341c7ea53f6c95a5000faad6a0c861cffdac5e0e` |
| b094377.txt | `fd4b7548e2604284ee5bbd8f8e61b09a40ab9f572e101c73eeeab2ccbdb87105` |
| b094378.txt | `14f9bc4a26f320a9e75c45e2d58a04470f0bc014a753157939f75d70bf4c3eac` |
| b094379.txt | `8d8eb3f00d9e5b06779a0dc095f88ef7c4aee8a8f459e74bef9e79b567da5bb7` |
| b094380.txt | `1e726d2288a4f44c5e1ca9dad680dab4c8b9131f9955da53f338e2071203eaff` |
| b094381.txt | `da64f4525b5915138164040fe5b588ae175b3523aa4201c3e31df0b6382faf8e` |
