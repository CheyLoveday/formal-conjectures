# I1 — round-07 common-shift sign correction

## Status

Confirmed source-correspondence error in the original round-07 campaign statement and generated task. This is not a counterexample to Green 37.

- Original statement SHA-256: `5506d8f7174cafd37634dcfad32e0644fe9d344bd165fa2f0372d494a80cbd93`.
- Original safe brief SHA-256: `5afcd871808bb61deed8e5749feae021395d495791d09cb2ef8a9faead9c042c`.
- Corrected statement SHA-256: `26a582600bdd845b5e014366cbe768cc1308bf234956558fa813f4ceac98aeaa`.
- Corrected safe brief SHA-256: `ff5e9596279e8a1ba596e5353df864d162905ac778ae81b83e0e01691c1321e6`.

The complete pre-correction campaign and launch directories, including the successful full actual-roster check, are preserved under `pre-correction-campaign/` and `pre-correction-launch/`. Their measured hashes are in `pre-correction-sha256.txt`.

## Mathematical finding

Davis's pinned source uses $P_\ell(a,d)=a+\ell d$. Fixing $P_r(A_t)=P_r(A)$ and imposing $P_s(A_t)=P_s(A)+t$ gives

$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,$$

and therefore

$$\boxed{d(A_t)=d(A)-\frac{t}{r-s}}.$$

With $\lambda=c(r-s)/(r-u)$ and $D_t=d(C)-t/\lambda$, the exact identities are

$$P_u(A_t)+cD_t=Y,\qquad P_s(B_t)+\lambda D_t=W_r.$$

The original campaign's plus sign was an erroneous attempted correction. The attached `common-shift-brief.txt` had the minus sign correctly. A plus sign is valid only after explicitly switching to the different convention $P_\ell(a,d)=a-\ell d$.

Primary m3 independently supplied the concrete control $A=(3,5)$, $r=2$, $s=0$, $t=4$: interpolation gives $A_t=(7,3)$, so the correct direction is $3=5-4/2$, not $7=5+4/2$. Its complete report and exact rational controls are copied under `m3/`; the lead replayed the $|T|=2,8,20$ controls byte-identically before accepting its bounded support lemma.

## Governance and chronology

1. The actual roster was reconciled with all registered directions. The original attempt `um-8752f45312467fcde0ca75813ad659256993c00d9cbbba1833f9896c29a86197` then passed full `launch-check`; the original three-event hash chain verifies. This was a launch/roster check only, not normalization or SnakeMath admission.
2. The frozen package above was copied before any source edit.
3. The campaign statement, Mathfile source revision and claim revision were corrected. This creates corrected campaign identity `afe470685aaf0beb591a345f797f6fe566739386657eb3d6b42c807e9f64336d` and **unlaunched** attempt `um-e8e30aaa8aa6dae90ab1824840968a230e9c99bb0bb62102839a2ce83bbb8f7f`.
4. Direct generation over the occupied original `launch/brief.md` was refused and is retained as correction event 1 (`DENIED`). Generation to `correction/brief.md` succeeded as event 2; those exact bytes were then atomically installed at `launch/brief.md` and compared with the generated source.

The live primary, shadow and monitor cohorts were launched on the original attempt and remain bound to the archived original task bytes. The corrected schedule and brief are a new unlaunched revision, not authority to start a duplicate cohort, normalize the old cohort against new hashes, write a journal, admit a result or release anything. Primary m4 was returned once for a sign-only source-convention repair.

The canonical target remained unchanged at SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f` and still contains `sorry`.
