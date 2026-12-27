# R9-M3-02 — C3c PDF source-note correction

The primary report contains a small source-note error in its DFZ-8 paragraph: it says the pinned C3c PDF Table 3 displays coefficient $2$ on $I(B;C\mid A)$. Direct `pdftotext -layout` extraction of the pinned PDF (SHA-256 `70d21515fb381131e38b3499d435a3ae087fec93ed38fa92c83327ba98ac2eea`) shows Table 3 actually displays coefficient **1**, agreeing with original DFZ and the executable controls. There is no PDF typo to correct.

The executable always used the correct coefficient 1, so this is a documentation/source-fidelity correction only. The two-page entropy obstruction, recovery repair, elimination certificate and exact $1/30$ residual are unaffected. The lead's earlier verdict phrase accepting a "corrected DFZ-8 C3c typo observation" is withdrawn. No Green-37 conclusion is changed.
