from fractions import Fraction as Fr
src = open('genuine_chain.py').read()
exec(src.split("p_o, del_o, gam_o")[0])
print("n walks", len(walks), "sum p", sum(w[3] for w in walks), "sum p^2", sum(w[3]**2 for w in walks))
print("prob types", set(type(w[3]).__name__ for w in walks))
pairs_eq = Fr(0); cnt = 0
outs = {}
for w1 in walks:
    for w2 in walks:
        x1, x2 = V_(*w1[:3]), V_(*w2[:3])
        if (x1["Z"], x1["Y"]) == (x2["Z"], x2["Y"]):
            pairs_eq += w1[3] * w2[3]; cnt += 1
print("sum over equal-output pairs:", float(pairs_eq), "count", cnt)
byout = {}
for w in walks:
    x = V_(*w[:3]); byout[(x["Z"], x["Y"])] = byout.get((x["Z"], x["Y"]), Fr(0)) + w[3]
print("sum_o p_o^2 =", float(sum(q*q for q in byout.values())), " outputs", len(byout), " sum p_o", float(sum(byout.values())))
big = max(byout.items(), key=lambda kv: kv[1]); print("largest output mass", big[0], float(big[1]), "walks above it:", sum(1 for w in walks if (V_(*w[:3])["Z"], V_(*w[:3])["Y"]) == big[0]))
