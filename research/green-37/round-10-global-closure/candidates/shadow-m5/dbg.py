exec(open('genuine_chain.py').read().split("p_o, del_o, gam_o")[0])
from fractions import Fraction as Fr
tot_pairs = Fr(0); n_eq = 0; keys = set()
sample = None
for (A1, B1, C1, p1) in walks[:3]:
    x1 = V_(A1, B1, C1); print("walk", A1, B1, C1, p1, {k: (str(v), type(v).__name__) for k, v in x1.items()})
