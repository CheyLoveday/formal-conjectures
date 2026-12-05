# Two fixed predecessor rows

At an arrival at position $i$ with value $s>47$, select the actual incoming parent $p=a_{i-1}$ and its immediate predecessor $q=a_{i-2}$. A row of $u$ contains exactly the already observed child positions $j<i$ with $a_{j-1}=u$. This includes $i-1$ as a child of $q$. A tagged witness is an unordered pair of distinct earlier positive positions summing to $s$ with at least one position in the chosen row. The expanded test can use any occurrence of a child label already present in that row. Take a set union of the two rows' witnesses. Both rules retain one common time and count each positional pair once.

At position 108, 85 arrives from 67, preceded by 83. Row 67 gives pairs $(4,106),(5,106),(31,97)$. Row 83 gives $(23,107)$ and $(34,107)$ among the tagged witnesses. Thus four are already available before the first visit. At position 92, 66 arrives from 63 preceded by 64. Neither expanded row supplies more than two witnesses. Their union gives $(22,83),(24,83),(7,82),(7,91)$. For the return to 3,274 at position 4,860, the two expanded rows supply one pair each, $(143,4648)$ and $(15,4718)$.

| Row rule and arrival rank | Eligible | Incoming succeeds | Predecessor succeeds | Union succeeds | Both individually fall short but union succeeds |
| --- | ---: | ---: | ---: | ---: | ---: |
| Tagged, first visit | 8,700 | 799 | 1,568 | 3,087 | 880 |
| Expanded, first visit | 8,700 | 1,958 | 3,407 | 4,489 | 254 |
| Tagged, second visit | 4,772 | 1,421 | 1,845 | 2,634 | 85 |
| Expanded, second visit | 4,772 | 1,750 | 2,307 | 2,935 | 3 |

The thresholds are four pairs on a first visit and two on a second. On the genuine first arrival at 51, the two expanded rows yield only one of the 41 actual positive pairs. This refutes the universal claim for these two fixed rows. The first return failure occurs at position 81, with value 49. The panel covers every eligible position 65 through 16,384 of the frozen seed. All pairs in each retained example were checked against literal position enumeration. For the panel through position 128 an independent literal-pair filter also checks completeness of each row's output, including midpoint, overlap, and timing semantics.

From this folder run `python3 -B panel.py` and compare stdout with [results.json](results.json). The script authenticates the frozen certificate before use. Its controls detect reversed overlap, self-pairing, reuse of another occurrence of the same value under the tagged rule, and a late partner.
