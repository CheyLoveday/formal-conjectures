"""Certify positive-sum exclusion for the first beta ordinate, with an exact meet-in-the-middle scan."""
import argparse
from fractions import Fraction
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile


HERE = Path(__file__).resolve().parent
ARCHIVE = "29d264e85d4af3480fff2631466e1b3a4d80fc64bc7602592bd0daf6d6f14f3d"
LIMIT = 112
BITS = 96
SCALE = 1 << BITS


def stdin_centers(centers):
    return "".join(f"{c}\n" for c in centers).encode()


def load_and_refine(archive, work, prefix):
    if hashlib.sha256(archive.read_bytes()).hexdigest() != ARCHIVE:
        raise ValueError("expected the retained second-round result archive")
    with zipfile.ZipFile(archive) as z:
        coarse = list(map(int, z.read("inputs/beta-census-3000.txt").splitlines()))
        c_source = z.read("lattice/bracket.c")
    if len(coarse) != 3130 or sorted(set(coarse)) != coarse:
        raise ValueError("expected the ordered 3130-zero census")
    # On the coarse 2^-42 grid the 2^-32 guard has radius 1024.
    last = next(i for i,c in enumerate(coarse) if c-1 > LIMIT*(coarse[0]+1)+1024)
    seeds = coarse[:last+1]
    src = work/"bracket.c"
    src.write_bytes(c_source)
    exe = work/"bracket"
    flags = ["cc", "-O2", f"-DBRACKET_COUNT={len(seeds)}", f"-DBRACKET_BITS={BITS}", src]
    if prefix:
        flags.extend(["-I"+str(prefix/"include"), "-L"+str(prefix/"lib"), "-Wl,-rpath,"+str(prefix/"lib")])
    subprocess.run([*flags,"-lflint","-lmpfr","-lgmp","-o",exe],check=True)
    env = os.environ.copy()
    if prefix and sys.platform=="darwin":
        env["DYLD_LIBRARY_PATH"] = str(prefix/"lib")+os.pathsep+env.get("DYLD_LIBRARY_PATH","")
    raw = subprocess.check_output([exe], input=stdin_centers(seeds), env=env)
    fine = list(map(int,raw.splitlines()))
    radius = 1 << (BITS-42)
    if len(fine)!=len(seeds) or any(abs(t-k*radius)+1>radius for t,k in zip(fine,seeds)):
        raise ValueError("a refined bracket fails containment in its original interval")
    if sorted(set(fine)) != fine:
        raise ValueError("refined centers must remain strictly ordered")
    return fine, hashlib.sha256(raw).hexdigest()


def scan(exe, centers, limit, pivot, guard_bits):
    raw = subprocess.check_output([exe,str(limit),str(pivot),str(guard_bits)],input=stdin_centers(centers))
    return json.loads(raw)


def direct(centers, limit, guard_bits):
    """Visit complete multisets by their least remaining index; no modular lookup or decomposition."""
    v = centers[0]
    guard = SCALE >> guard_bits
    bound = limit*(v+1)+guard
    max_terms = bound//(centers[1]-1)
    others = [t for t in centers[1:] if t-1<=bound]
    lower,upper,count = guard,None,0
    def visit(first, total, length):
        nonlocal lower,upper,count
        count += 1
        if length:
            q=total//v
            for k in (q,q+1):
                if 1<=k<=limit:
                    gap=abs(total-k*v)
                    if gap <= guard+limit+max_terms:
                        lower=min(lower,max(0,gap-k-length))
                        hi=gap+k+length
                        upper=hi if upper is None else min(upper,hi)
        for j in range(first,len(others)):
            if total+others[j]>bound+max_terms:
                break
            visit(j,total+others[j],length+1)
    visit(0,0,0)
    return lower,upper,count


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--round2",type=Path,default=HERE.parent/"inputs/round2.zip")
    default=Path.home()/"Applications/SageMath-10-9.app/Contents/Frameworks/Sage.framework/Versions/10.9/local"
    parser.add_argument("--flint-prefix",type=Path,default=os.environ.get("FLINT_PREFIX") or (default if default.is_dir() else None))
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="positive-beta-sums-") as tmp:
        work=Path(tmp)
        centers,refined_sha=load_and_refine(args.round2,work,args.flint_prefix)
        exe=work/"sums"
        subprocess.run(["c++","-O3","-std=c++17","-Wall","-Wextra",HERE/"sums.cpp","-o",exe],check=True)
        small_limit,small_guard=32,14
        lower,upper,count=direct(centers,small_limit,small_guard)
        small=scan(exe,centers,small_limit,7,small_guard)
        if upper is None or (lower,upper)!=(int(small["gap_lower_units"]),int(small["gap_upper_units"])):
            raise ArithmeticError("direct complete enumeration and indexed search disagree")
        # First equality in the first fixture uses three different summands.
        fixtures = [
            ([6*SCALE,51*SCALE//8,129*SCALE//16,153*SCALE//16,40*SCALE],4,4,[2,3,4]),
            ([6*SCALE,10*SCALE,40*SCALE],5,5,[2,2,2]),
            ([6*SCALE,12*SCALE-2,24*SCALE],2,2,[2]),
            ([6*SCALE,12*SCALE+2,24*SCALE],2,2,[2]),
        ]
        for z,k,expected_k,indices in fixtures:
            test=scan(exe,z,k,1,32)
            if (int(test["gap_lower_units"]),test["witness_multiplier"],test["witness_ordinate_indices"])!=(0,expected_k,indices):
                raise ArithmeticError("planted relation or endpoint-near equality escaped the screening")
        result=scan(exe,centers,LIMIT,9,32)
    lower,upper=int(result["gap_lower_units"]),int(result["gap_upper_units"])
    if not (0<lower<=upper<SCALE>>32):
        raise ArithmeticError("the run did not isolate a positive global separation inside the guard")
    k=result["witness_multiplier"]
    indices=result["witness_ordinate_indices"]
    if not 1<=k<=LIMIT or not indices or any(j<2 or j>len(centers) for j in indices):
        raise ArithmeticError("invalid positive-sum witness")
    discrepancy=abs(k*centers[0]-sum(centers[j-1] for j in indices))
    if discrepancy+k+len(indices)!=upper:
        raise ArithmeticError("the independent upper-witness substitution differs")
    print(json.dumps({"round2_sha256":ARCHIVE,"refined_centers_sha256":refined_sha,
          "refined_centers_including_sentinel":len(centers),"dyadic_bits":BITS,
          "multiplier_interval":[1,LIMIT],"positive_sum_guard":"1/4294967296",
          "global_gap_lower":str(Fraction(lower,SCALE)),"global_gap_upper":str(Fraction(upper,SCALE)),
          "search":result,"direct_control":{"max_multiplier":small_limit,
          "full_multisets_including_empty":count,"guard_bits":small_guard,
          "gap_lower_units":small["gap_lower_units"],"gap_upper_units":small["gap_upper_units"]},
          "adverse_controls":"three distinct, three repeated, and near-singletons on both sides detected"},
          sort_keys=True,indent=2))


if __name__=="__main__":
    main()
