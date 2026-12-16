# Sources and changes

Keep these notices and the two licence texts with any copy of the Lean sources. [Source identities](../verification/sources.json) give the revisions and hashes of the snapshots used for this work.

## Apache 2.0

See the [licence](Apache-2.0.txt).

- The Formal Conjectures Authors, 2026. The statements and definitions originate in the [Erdős catalogue](https://github.com/google-deepmind/formal-conjectures/tree/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems). The project uses standalone imports, removes catalogue metadata and gives proofs. The proof of the upper bound for 393 is adapted in `Four/Conclusion.lean`.
- OpenAI, [classical abc](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI). The project includes the transitive OpenAI imports of `OAI.NumberTheory.ABC.Main`. Of 507 files, 499 retain the upstream bytes. The eight modified files below use a local Lean 4.35 port previously prepared for the 943 project. The [exact patch](../verification/abc-lean435.diff) and [per-file source and staged hashes](../verification/abc-files.json) specify all changes. No verification result from that project transfers to this one.
- Peilin Liu, 2026, [JSP324 direct proof](https://github.com/peilinliu66-dev/jsp-000324-lean/tree/9f0d9b6e45d706261bc6def704766d2480f344e8/JSP324/Direct). All five candidate modules in `JSP324/Direct` retain the supplied bytes. The prime-wise omission count and minimum witness in `Four/Sieve.lean` and `Four/SharpSpan.lean` adapt parts of Liu's proofs. The reference restates selected theorem types in `Span.lean`.
- Steven Kearney, [Radicals, gaps and consecutive products](https://github.com/steven-khimba/open-math-agents/blob/a2cb6dd610a2190615a75ea39d444a4bf610adc8/research/ABCSix/Radicals.tex). Section 3 reconstructs the leading-constant argument.
- Mathlib contributors, [revision fc4f59e](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib). `PrimeAsymptotics` backports the compact support and Wiener–Ikehara arguments, adds an improper integral lemma and extracts the prime number theorem results needed here. The adaptations change imports and proofs for 4.35. The original authors include Terence Tao, the PrimeNumberTheoremAnd contributors, David Loeffler (ImproperIntegrals, copyright 2023) and Alastair Irving (Chebyshev, copyright 2025, with Terry Tao and Ruben Van de Velde).

### Changes below `OAI/NumberTheory`

| Modified file | Change |
| --- | --- |
| `ABC/Count/Main.lean` | Express the dimension contradiction via injectivity. |
| `Transcendence/Arith/Gauge/Exact.lean` | Same dimension argument. |
| `Transcendence/Arith/Place/Defs.lean` | Remove two redundant local finite generation instances. |
| `Transcendence/Arith/Place/Value.lean` | Apply the logarithm identity explicitly. |
| `Transcendence/Schanuel/TensorHeight/FiniteGeneration.lean` | Unpack finite generation with the current equivalence. |
| `Transcendence/Schanuel/TensorHeight/Weights.lean` | Use both directions of that equivalence. |
| `Transcendence/Shared/Batcher.lean` | Update xor proofs. |
| `Transcendence/Tensor/Diagonal/HostCargo.lean` | Import the Finset maximum API. |

## MIT and CC BY 4.0

Chey Loveday's odProof RC1 verification helper is reproduced byte for byte as [FocusedAxioms-rc1.lean.txt](../specification/FocusedAxioms-rc1.lean.txt) under the [odProof MIT licence](odproof-MIT.txt).

Mark Vladimir Prizmic, copyright 2026. The [MIT licence](Prizmic-MIT.txt) is identical in the two code sources.

- [Erdős 373](https://github.com/markprizmic1-source/erdos373-abc-lean/tree/7645045cff72e79a51639cb6081b43ac8bf2e939/Erdos373Abc) supplies the four `Erdos373Abc` modules. `Analysis.lean` uses a Chebyshev upper bound and the local short-interval port.
- [Consecutive products](https://github.com/markprizmic1-source/oeis-conjecture-proofs/tree/b8bf9bcef11f6832802cbbe1bedb9827433b5bf3/lean/openai_unconditional/MarkPort) supplies `MarkPort`. `Erdos367Abc.lean` is an excerpt covering full-part inequalities. The 935 limit proof adapts the squeeze argument to use the all-width estimate directly.
- Section 6 recasts the cancellation construction in [Erdős Problems 367 and 935 under the abc conjecture, with Lean formalizations](https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/b8bf9bcef11f6832802cbbe1bedb9827433b5bf3/paper/erdos935_abc.tex), © 2026 Mark Vladimir Prizmic, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The notation, organisation and reduction through the common two-endpoint inequality have changed.
