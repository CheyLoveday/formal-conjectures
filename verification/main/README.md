# Main-development additions

`BadCoreSeed.lean` and `RootPairLower.lean` are located with the other preserved
sources in `verification/native/`, but are built into this separate main
environment by `verification/build_native_additions.py`.

Their audit is distinct from `verification/native/InterfaceAudit.lean`: the
archived native candidate and this main development both have a declaration
named `A343099.Bad`, so their modules cannot simply be imported together.
`RootPairLower` explicitly proves the literal archive representation and
reduced-form count bridges; it does not assume that the two declarations are
identical. The seed and exact repeated-count modules do not close the remaining
Gauss or boundary theorem.
