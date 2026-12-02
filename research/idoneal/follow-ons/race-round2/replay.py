"""Local numerical workers for the second mod-four campaign."""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
ARCHIVE = ROOT/"inputs/round1.zip"
ARCHIVE_DIGEST = "c452d2827d33f1676c0964fca8f6fa661dea6798ec036eb6ffbf0bcdbe1ef297"
CENSUS_DIGEST = "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18"


def py(source, *args, env=None):
    return subprocess.check_output([sys.executable, "-B", source, *args], env=env)


def prior(census):
    if sha256(ARCHIVE.read_bytes()).hexdigest()!=ARCHIVE_DIGEST:
        raise ValueError("Round-one evidence selection differs")
    with zipfile.ZipFile(ARCHIVE) as packet, tempfile.TemporaryDirectory() as work:
        prior_folder=Path(work)
        for path in packet.namelist():
            name=Path(path)
            if name.parent==Path("prime-race") and name.suffix in {".h",".c",".txt",".py"}:
                (prior_folder/name.name).write_bytes(packet.read(path))
        observed=json.loads(py(prior_folder/"replay.py"))
        if observed!=json.loads(packet.read("evidence/race.json")):
            raise ValueError("Prior numerical replay differs from its receipt")
        data=(prior_folder/"beta-census-3000.txt").read_bytes()
        if sha256(data).hexdigest()!=CENSUS_DIGEST or data!=(ROOT/"inputs/beta-census-3000.txt").read_bytes():
            raise ValueError("Unexpected census identity")
        census.write_bytes(data)
        return {"census_sha256":CENSUS_DIGEST,"positive_zeros":observed["census_count"]}


def flint(source, data, defines=()):
    default=Path.home()/"Applications/SageMath-10-9.app/Contents/Frameworks/Sage.framework/Versions/10.9/local"
    prefix=Path(os.environ.get("FLINT_PREFIX",default))
    env=os.environ.copy()
    if sys.platform=="darwin":
        env["DYLD_LIBRARY_PATH"]=str(prefix/"lib")+os.pathsep+env.get("DYLD_LIBRARY_PATH","")
    with tempfile.TemporaryDirectory() as temp:
        binary=Path(temp)/"check"
        subprocess.run([os.environ.get("CC","cc"),"-std=c11","-O2",*defines,"-isystem",str(prefix/"include"),
                        source,"-L"+str(prefix/"lib"),"-Wl,-rpath,"+str(prefix/"lib"),
                        "-lflint","-lmpfr","-lgmp","-o",binary],check=True)
        return subprocess.check_output([binary],input=data,env=env)


def worker(name,census):
    if name=="prior":
        return prior(census)
    data=census.read_bytes()
    if sha256(data).hexdigest()!=CENSUS_DIGEST:
        raise ValueError("Unexpected zero input")
    env={**os.environ,"RACE_CENSUS":str(census.resolve())}
    if name=="lattice":
        folder=ROOT/name
        if flint(folder/"bracket.c",data)!=(folder/"centers.txt").read_bytes():
            raise ValueError("Refined brackets differ")
        raw=py(folder/"certificate.py")
    elif name=="smoothing":
        folder=ROOT/name
        high=flint(ROOT/"lattice/bracket.c",data,("-DBRACKET_BITS=2304","-DBRACKET_COUNT=64"))
        if high!=(folder/"centers.txt").read_bytes():
            raise ValueError("64-mode brackets differ")
        expected=b"lower-end minimum < -1e-11; upper-end minimum > 1e-11"
        if flint(folder/"ends.c",data).strip()!=expected:
            raise ArithmeticError("Gaussian endpoint interval check failed")
        raw=py(folder/"certificate.py")
    elif name=="variance":
        folder=ROOT/name
        if flint(folder/"baseline.c",b"").strip()!=b"155567979 < 10^9 b < 155567980":
            raise ValueError("Baseline check failed")
        raw=py(folder/"tail.py")
    elif name=="moments":
        folder=ROOT/name
        raw=py(folder/"check.py","--census",census,env=env)
    elif name=="reverse":
        folder=ROOT/name
        raw=py(folder/"check_reverse.py",env=env)
    elif name=="scalar":
        folder=ROOT/"reverse"
        with tempfile.TemporaryDirectory() as temp:
            binary=Path(temp)/"spectrum"
            subprocess.run(["c++","-std=c++17","-O3",folder/"check_spectrum.cpp","-o",binary],check=True)
            if subprocess.check_output([binary,census])!=(folder/"spectra.txt").read_bytes():
                raise ValueError("Direct reverse support audit differs")
        result=json.loads(py(folder/"check_scalar.py",env=env))
        if result!=json.loads((folder/"scalar-receipt.json").read_bytes()):
            raise ValueError("Scalar reverse bound differs")
        return result
    elif name=="models":
        result=json.loads(py(ROOT/"existence/check_models.py"))
        if result!=json.loads((ROOT/"existence/models.json").read_bytes()):
            raise ValueError("Synthetic controls changed")
        return result
    else:
        raise ValueError(name)
    receipt=json.loads(raw)
    if receipt!=json.loads((folder/"receipt.json").read_bytes()):
        raise ValueError(f"{name} result differs from its retained receipt")
    return receipt


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("worker",choices=["prior","lattice","variance","moments","reverse","scalar","models","smoothing"])
    parser.add_argument("census",type=Path)
    parser.add_argument("output",type=Path)
    args=parser.parse_args()
    args.output.write_text(json.dumps(worker(args.worker,args.census),indent=2,sort_keys=True)+"\n")
