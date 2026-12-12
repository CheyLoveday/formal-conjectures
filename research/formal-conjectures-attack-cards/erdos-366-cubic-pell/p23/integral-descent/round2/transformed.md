# Independent orientation and inverse test

The [transformed replay](thue_review.gp) applies the following unimodular substitutions to the trace cubics before using the unconditional PARI Thue solver.

| Orientation | Forward $(x,y)$ | Reverse $(X,Y)$ | Solutions $(X,Y)$ |
|---|---|---|---|
| $s=0$ | $(X,X+Y)$ | $(x,y-x)$ | $(1,-1)$ |
| $s=4$ | $(Y,-X)$ | $(-y,x)$ | none |

These substitutions biject the whole integral lattice, including points with either coordinate zero. The first sends the surviving solution back to $(x,y)=(1,0)$, giving $h=2418$ and $u=1$. Undoing the initial conjugation also gives $u=-1$. Neither sign satisfies $b_0\mid u$. The second orientation gives no further integral pairs. The [output](review.jsonl) records the orientation, transformed coefficients in descending order and each solution with inverse. This tests the encoding and recovery using the same PARI implementation for the complete Thue step.

The second orientation can also be removed without the solver **when $3\mid h$**, as required by cube-fullness of $6h^3$. Modulo 9 the trace coefficients at $s=4$ are $(8,6,6,2)$. Thus trace one implies $x+y\equiv2\pmod3$. Since $h\equiv2x(x+y)\pmod3$, one would need $x\equiv0$ and $y\equiv2\pmod3$. The trace would then be $2y^3\equiv7\pmod9$, a contradiction. This argument does not classify solutions with $3\nmid h$.

An early test substituted the second pair of variables sequentially, producing a polynomial of the wrong degree. The degree guard rejected it before the second solver call. The replay uses a fresh variable and checks both degree and discriminant before solving. It requires both output rows and an empty diagnostic stream.
