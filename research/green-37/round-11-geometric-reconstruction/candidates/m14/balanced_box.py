import sys, math, lift_family as lf
L = int(sys.argv[1])
# balanced rational box: l' in [0,L^2], m,n,a,b in [0,L]  (height -> 3/2 on slopes {0,1,2})
S = [(a, b) for a in range(L + 1) for b in range(L + 1)]
o = lf.run(L * L + 1, L + 1, L + 1, S)
for k_, v in o.items():
    print(f"{k_}: {v}")
