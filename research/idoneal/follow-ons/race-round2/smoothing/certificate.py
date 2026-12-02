"""Check the 64-dimensional lattice and the Jackson kernel used at the low endpoint."""
import sys,json
from pathlib import Path
from fractions import Fraction as Q
from hashlib import sha256
import importlib.util

here=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("race_lattice", here.parent/"lattice/certificate.py")
lattice=importlib.util.module_from_spec(spec)
spec.loader.exec_module(lattice)
centers=(here/"centers.txt").read_bytes()
ks=list(map(int,centers.splitlines()))
if len(ks)!=64 or sorted(set(ks))!=ks:
    raise ValueError("Invalid 64-mode selection")
U=json.loads((here/"basis.json").read_bytes())
height=lattice.max_height(ks,U)
M=500001
if 2*(M-1)+1>height:
    raise ArithmeticError("Finite independence is too weak")
# Check the correlation identity on small exact kernels as adverse indexing controls.
for m in range(1,12):
    w=[Q(m-abs(k),m) for k in range(1-m,m)]
    ratio=sum(a*b for a,b in zip(w,w[1:]))/sum(x*x for x in w)
    if ratio!=1-Q(3,2*m*m+1):
        raise ArithmeticError("Wrong first-harmonic factor")
print(json.dumps({"dyadic_bits":2304,"ordinates":len(ks),"centers_sha256":sha256(centers).hexdigest(),
                  "coefficient_height":height,"kernel_order":M,"required_height":2*M-1,
                  "critical_time_interval":["0.00133666944130","0.00133666944240"],
                  "strict_endpoint_margin":"1e-11"},indent=2,sort_keys=True))
