exec(open('genuine_chain.py').read().split("# per-output collision decomposition")[0])
# per-output: I(A;D|O) == H(A|O) == H(U|O) == H(X|O) == H(D|O)  (m6 theorem), exact via counts
from collections import defaultdict
fib = defaultdict(list)
for A,B,C,p in walks:
    x = var(0,A,B,C); fib[(x["Z"], x["Y"])].append((A, x["U"], x["X"], x["D"], p))
worst = 0.0; tot = Fr(0)
for o, lst in fib.items():
    po = sum(q[4] for q in lst)
    def Hc(idx):
        agg = defaultdict(Fr)
        for q in lst: agg[q[idx]] += q[4]
        return -sum(float(v/po)*log(float(v/po)) for v in agg.values())
    def Hj(i,j):
        agg = defaultdict(Fr)
        for q in lst: agg[(q[i],q[j])] += q[4]
        return -sum(float(v/po)*log(float(v/po)) for v in agg.values())
    I = Hc(1) + Hc(3) - Hj(1,3)   # I(U;D|O)
    vals = [Hc(k) for k in (0,1,2,3)]
    worst = max(worst, max(abs(v - vals[1]) for v in vals), abs(I - vals[1]))
    tot += po
print("outputs:", len(fib), " total mass", float(tot), " max |H(.|O)-H(U|O)|, |I(U;D|O)-H(U|O)| over all fibres:", worst)
# debug worst fibre
rec = []
for o, lst in fib.items():
    po = sum(q[4] for q in lst)
    def Hc(idx):
        agg = defaultdict(Fr)
        for q in lst: agg[q[idx]] += q[4]
        return -sum(float(v/po)*log(float(v/po)) for v in agg.values())
    vals = [Hc(k) for k in (0,1,2,3)]
    rec.append((max(abs(v - vals[1]) for v in vals), o, [round(v,3) for v in vals], [(q[0], q[1], q[2], q[3], str(q[4])) for q in lst][:4]))
rec.sort(reverse=True)
w = rec[0]; print("worst:", w[0], w[1], w[2]); 
for t in w[3]: print("   ", t)
