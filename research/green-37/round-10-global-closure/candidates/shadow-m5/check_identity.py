exec(open('genuine_chain.py').read().split("# per-output collision decomposition")[0])
def E2(f): return ent(f)[0]
HZW = E2(lambda A,B,C: (var(0,A,B,C)["Z"], var(0,A,B,C)["W"]))
HZV = E2(lambda A,B,C: (var(0,A,B,C)["Z"], var(0,A,B,C)["V"]))
HAU = ent(lambda A,B,C: (A, var(0,A,B,C)["U"]))[0] - ent(lambda A,B,C: var(0,A,B,C)["U"])[0]
print("H(Z,W)=",round(HZW,5)," H(A)-H(A|U)+H(Z,V)=",round(HA-HAU+HZV,5)," diff=",round(HZW-(HA-HAU+HZV),5))
# also the exact identity that IS true: H(O_r)=H(A,B,C)-H(U|O_r)
HUO = ent(lambda A,B,C: (var(0,A,B,C)["Z"],var(0,A,B,C)["Y"],var(0,A,B,C)["U"]))[0]-HZW if False else None
HABC = ent(lambda A,B,C: (A,B,C))[0]
HUYZ = ent(lambda A,B,C: (var(0,A,B,C)["U"],var(0,A,B,C)["Y"],var(0,A,B,C)["Z"]))[0]
HZY = E2(lambda A,B,C: (var(0,A,B,C)["Z"],var(0,A,B,C)["Y"]))
print("H(A,B,C)-H(U|Z,Y)=",round(HABC-(HUYZ-HZY),5)," H(Z,Y)=",round(HZY,5))
HUonly = ent(lambda A,B,C: var(0,A,B,C)["U"])[0]
HAU_joint = ent(lambda A,B,C: (A, var(0,A,B,C)["U"]))[0]
print("H(Z,W)=",round(HZW,5),"  H(A|U)+H(Z,V)=",round(HAU_joint-HUonly+HZV,5), "  diff=", round((HAU_joint-HUonly+HZV)-HZW,5))
