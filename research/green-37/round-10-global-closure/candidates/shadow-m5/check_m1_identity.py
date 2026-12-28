exec(open('genuine_chain.py').read().split("# per-output collision decomposition")[0])
def E(*names):
    return ent(lambda A,B,C: tuple(var(0,A,B,C)[n] for n in names))[0]
g = lambda n: lambda A,B,C: var(0,A,B,C)[n]
HZW, HUW, HZUW, HW, HA, HU = E("Z","W"), E("U","W"), E("Z","U","W"), E("W"), ent(lambda A,B,C: A)[0], E("U")
I_direct = HZW + HUW - HZUW - HW
HUcondW = E("U","W") - E("W"); HUcondZW = E("U","Z","W") - E("Z","W")
HB = ent(lambda A,B,C: B)[0]; HV=E("V")
print("I(Z;U|W) direct:", round(I_direct,5), " H(U|W)-w:", round(HUcondW-HUcondZW,5), " 2H(B)-H(V)-H(W)-w form:", round(2*HB-HV-HW-HUcondZW,5), " m1 form H(Z,W)-H(A):", round(HZW-HA,5))
# clean identity candidates
# in m4 linear law (bits): H(Z,W)=15,H(U,W)=14,H(Z,U,W)=18,H(W)=9,H(A)=10
print("m4 law: I(Z;U|W)=",15+14-18-9," m1 form:",15-10," my form H(U|W)-w=(14-9)-3=",5-3)
