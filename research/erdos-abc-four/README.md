# Factorials, short intervals and the powerful part

Four deductions for Erdős problems **393, 373, 977 and 935**. The factorisation span has logarithmic deficit with upper coefficient one. Nontrivial products of factorials form a finite set. The largest prime of $n!+1$ is eventually at least $(1-\delta)n\log n$ for each $\delta>0$. All three principal consecutive-product conclusions hold at the stated fixed widths.

These are reconstructions of earlier work. The paper makes no priority claim. It gives no maximum or two-factor classification for 373. The factorial variant of 977 is separate from the question about $2^n-1$. The lower bound in 935 uses an unconditional Pell construction. The other arguments use classical abc.

## Start here

- **Read the [ten-page paper](paper/Factorials.pdf)**. Sections 1–2 give the statements and shared estimates. Sections 3–7 give the proofs. Section 8 records antecedents and scope.
- **Read the [16 December closure and stress tests](verification/CLOSURE.md)** for the four lists through one million in 373, the sharp power-neighbour exponent in §5, and the exact Pell valuation and growth exponent in 935. The record includes the exhaustive search arguments and reproduction commands.
- **Review the [statement crosswalk](specification/CROSSWALK.md)** for the precise relation between the claims and the Lean declarations. The moving shifts and powerful neighbourhoods in §5 and the explicit logarithmic comparison in §7 are ordinary proofs.
- **Start Lean development in [Open Math OS](OPEN_MATH.md)** using the source-only handoff and [paste-ready brief](OPEN_MATH_BRIEF.txt). The [formal abc record](verification/formal-abc/README.md) gives the 15-target odProof campaign, budget and acceptance gates. The [15 December verification record](verification/README.md) contains the earlier candidate build and 13 downstream statement checks.

## odProof handoff

Open Math OS handles Lean development and preliminary testing. odProof handles the full assurance run after review of the Open Math return. The [selection](specification/selection.json) names the two classical abc declarations, 13 downstream declarations and nine protected definitions. The [focused plan](specification/focused.json) binds the exact [statement witnesses](candidate/check/Boundaries.lean) and axiom allowlists. The reference has separate statement transcriptions and shares proof bodies.

The following commands check the retained files and prepare a fresh pair of projects with odProof 0.1.0rc1. Run them from this directory. The preview uses offline placeholders and has no submission path. It neither runs Lean nor restores Mathlib.

```sh
python3 scripts/check.py
python3 scripts/prepare.py ../four-preview --preview
```

Choose a new output directory for each preparation. Use `--odproof /path/to/odproof` for a specific RC1 executable. The [preparation script](scripts/prepare.py) checks both inventories before writing the projects. Use its staged trees. The `reference/` folder here contains only the differing modules and project entry files.

| Material | Role |
| --- | --- |
| [Candidate root](candidate/Four.lean) | Imports the four proofs, including the full classical abc dependency. |
| [Reference inventory](specification/reference.sha256) | Fixes the complete reference, including all shared files. |
| [Proof sources and changes](licenses/NOTICE.md) | Records attribution, adaptations and licences. |
| [Publication source](paper/Factorials.md) | Sole editable manuscript, in Pandoc Markdown. Use the PDF for reading. |

## Paper build

The PDF is generated. Edit only `paper/Factorials.md`. From this directory, `python3 paper/render.py` builds the PDF and `python3 paper/render.py --check` compares a fresh render byte for byte. The tested setup used Pandoc 3.9.0.2, Tectonic 0.16.9 with a cached bundle, STIXGeneral and STIX Two Math. The PDF metadata includes the source path, command and SHA-256. Font or TeX changes may alter the output.
