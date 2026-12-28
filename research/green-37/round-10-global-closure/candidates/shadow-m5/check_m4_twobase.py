# Independent recomputation of ranks for primary m4's two-base linear law (vectors transcribed from residual.md).
def rank(rows):
    piv = {}
    for x in rows:
        while x:
            p = x.bit_length() - 1
            if p in piv: x ^= piv[p]
            else: piv[p] = x; break
    return len(piv)
e = [1 << i for i in range(18)]
Q, P_, R, J, N = e[0:2], e[2:4], e[4:6], e[6:8], e[8:10]
K, F = e[10:14], e[14:18]
A = Q + P_ + R + J + N
U = Q + P_ + J
Z = Q + R + N
X = P_ + R + [e[6] ^ e[8], e[7] ^ e[9]]
D = Q + K + F
V = Q + K
Y = K + [e[0]^e[2], e[1]^e[4], e[14]^e[3], e[15]^e[5], e[16]^e[6]^e[8], e[17]^e[7]^e[9]]
def vecs(ints): return [sum(1 << i for i in range(18) if m >> i & 1) for m in ints]
W = vecs([234693,92237,73794,11270,129100,88142,217290,2053,22537])
T = vecs([23,857,59,908,994,647])
S = vecs([81990,190595,188419,218115,126984,227524,196747,128136,222273])
E = vecs([7176,1221,4173,15555])
V_ = dict(A=A,U=U,V=V,D=D,X=X,Z=Z,T=T,Y=Y,W=W,S=S,E=E)
H = lambda *names: rank(sum((V_[n] for n in names), []))
exp = {"A":10,"D":10,"Y":10,"UV":10,"U":6,"V":6,"X":6,"Z":6,"T":6,"AD":18,"UD":14,"XD":16,"XY":16,"XV":12,"ZY":15,"TY":15,"ZW":15,"TS":15,
       "ZYT":18,"W":9,"S":9,"ZV":10,"TV":12,"XE":10,"ZE":10,"TE":10,"EW":12,"ES":12,"E":4,"ZT":10,"WS":14,"UO":18,"TO":18}
bad = []
for k, v in exp.items():
    got = H(*k) if k not in ("UO","TO") else (H("U","Z","W") if k == "UO" else H("T","S","U"))
    if got != v: bad.append((k, got, v))
print("rank mismatches vs report:", bad)
# conditional independences I(G;D|U)=I(G;D|V)=0 for all nonempty G subset of {A,U,X,Z,T}: H(GD|.)-H(G|.)-H(D|.) = H(GDU)-H(U)-... use H(GD|U)=H(GDU)-H(U)
import itertools
names = ["A","U","X","Z","T"]; mk = 0; cnt = 0
for r_ in range(1, 6):
    for G in itertools.combinations(names, r_):
        cnt += 1
        for cond in ("U", "V"):
            I = H(*G, "D", cond) + H(cond) - H(*G, cond) - H("D", cond)
            if I != 0: mk += 1
print("Markov rows checked:", cnt, "mismatches:", mk)
print("I(A;D|B) with B=(U,V):", H("A","D","U","V") + H("U","V") - H("A","U","V") - H("D","U","V"), " H(B)=", H("U","V"), " H(A|B)=", H("A","U","V")-H("U","V"))
# posterior: walks per output = 2^(H(AD)-H(O)); distinct U per output iff H(U,O)=18
for O in (("Z","W"),("T","S")):
    print(O, "walks/output 2^", H("A","D") - H(*O), " H(U,O)=", H("U", *O), " K=I(Z;W) or I(T;S)=", H(*O[0:1]) + H(*O[1:2]) - H(*O))
print("W subset (U+D) cap (Z+Y) rank check: H(U,D,W)=", H("U","D","W"), " H(U,D)=", H("U","D"), " H(Z,Y,W)=", H("Z","Y","W"), " H(Z,Y)=", H("Z","Y"))
