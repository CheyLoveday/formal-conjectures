#!/usr/bin/env python3
"""Check that broad all-signature output exactly contains the perm456 run."""
from pathlib import Path
import hashlib
from controls_and_validate import parse_raw,signatures
old=Path("weighted_2p63_k1e5.log").read_text().splitlines()
new=Path("weighted_2p63_k1e5_all.log").read_text().splitlines()
assert old[1:6]==new[1:6]
assert old[0]=="PARAM N 9223372036854775807 K 100000 mode perm456"
assert new[0]=="PARAM N 9223372036854775807 K 100000 mode all"
sigs=set(signatures("perm456"))
def rawset(lines,restrict):
    ans=[]
    for line in lines:
        if line.startswith("RAW "):
            h=parse_raw(line)
            if not restrict or (h[3],h[4],h[5]) in sigs: ans.append(h)
    return sorted(ans)
def endcounts(lines):
    out={}
    for line in lines:
        if line.startswith("END_PAIR "):
            q=line.split();out[int(q[1]),int(q[2])]=(int(q[4]),int(q[6]),int(q[8]))
    return out
r_old=rawset(old,False);r_new=rawset(new,True)
assert r_old==r_new,(len(r_old),len(r_new))
e_old=endcounts(old);e_new=endcounts(new)
for pair,v in e_old.items():
    # The broader run has extra target exponents, hence extra RAW rows; tested
    # pair counts and the (zero) valid-hit counts must nevertheless match.
    assert e_new[pair][0]==v[0] and e_new[pair][2]==v[2],(pair,v,e_new[pair])
print("CROSSCHECK_OK shared raw rows",len(r_old),"shared ordered exponent pairs",len(e_old))
print("kernel/term header lines",5,"identical (only PARAM mode differs)")
print("all_log_sha256",hashlib.sha256(Path("weighted_2p63_k1e5_all.log").read_bytes()).hexdigest())
