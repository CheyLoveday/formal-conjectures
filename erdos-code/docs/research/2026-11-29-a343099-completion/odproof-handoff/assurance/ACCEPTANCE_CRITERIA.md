# Selected assurance gates

Use odProof's [lean-proof-assurance skill and A01–A13 checklist](https://github.com/CheyLoveday/odproof/tree/cecb980fe7c3c7573418027e3a7b05002fdda442/.agents/skills/lean-proof-assurance) and actual current profile. Strict axiom allowlist only Classical.choice, Quot.sound, propext. No placeholder proof dependency, native evaluation axiom, or custom axiom.

| Gate | Finite/conditional scope now | Final research completion |
|---|---|---|
| A01 | Frozen source manifest and pins; verify materialization | Exact unconditional source closure, donor provenance |
| A02 | Literal roster/target, independent reference types | Literal unbounded statement |
| A03 | Source-text correspondence only | Elaborated types, definition bodies, no vacuity |
| A04 | Lamport-Plus crosswalk | Complete mathematical proof map |
| A05 | Cloud build NOT_RUN | Clean cloud build |
| A06 | Axiom query NOT_RUN | Allowed transitive and exported axioms only |
| A07 | Positive and adverse arithmetic controls; native controls pending | Boundary, missing-premise and wrong-spec controls |
| A08 | Native replay NOT_RUN | Actual native checker evidence |
| A09 | Separate expected types and finite reference; comparison NOT_RUN | Protected statement and definition comparison |
| A10 | Six-checker suite NOT_RUN | leanchecker, leanchecker-paranoid, lean4lean, nanoda, con-leche, con-ron each accepted |
| A11 | Reproduction NOT_RUN | Clean source/lock replay and confirmed cleanup |
| A12 | No independent human review claimed | Separate review of actual mathematical dependencies |
| A13 | Status NOT_RUN/OPEN; source-only packet | Authenticated receipt and independently acquired expected context, publication decision separate |

Focused mode is not full assurance. Record missing/failed/unsupported results separately; never infer pass from build success or historical receipts. Do not publish private drafts. No full-assurance request against an unproved T.
