"""Rebuild the FLINT verifier and return the local prime-race evidence as JSON."""

import json
import os
import subprocess
import sys
import tempfile
from fractions import Fraction
from pathlib import Path

from check_moments import fourth_bound


def main():
    here = Path(__file__).resolve().parent
    default_prefix = (Path.home() / "Applications/SageMath-10-9.app/Contents/Frameworks/"
                      "Sage.framework/Versions/10.9/local")
    prefix = Path(os.environ.get("FLINT_PREFIX", default_prefix))
    if not (prefix / "include/flint/acb_dirichlet.h").is_file():
        raise SystemExit("Set FLINT_PREFIX to an installation with FLINT's headers and library.")
    backend = os.environ.copy()
    if sys.platform == "darwin":
        backend["DYLD_LIBRARY_PATH"] = str(prefix / "lib") + os.pathsep + backend.get(
            "DYLD_LIBRARY_PATH", "")
    with tempfile.TemporaryDirectory(prefix="prime-race-replay-") as temporary:
        binary = Path(temporary) / "certify"
        subprocess.run([os.environ.get("CC", "cc"), "-std=c11", "-O2", "-isystem",
                        str(prefix/"include"), str(here/"certify.c"), "-L"+str(prefix/"lib"),
                        "-Wl,-rpath,"+str(prefix/"lib"), "-lflint", "-lmpfr", "-lgmp",
                        "-o", str(binary)], check=True)
        data = (here/"beta-brackets.txt").read_text()
        result = subprocess.run([binary], input=data, text=True, capture_output=True,
                                env=backend, check=True)
        census = (here/"beta-census-3000.txt").read_text()
        count = subprocess.run([binary, "--census"], input=census, text=True,
                               capture_output=True, env=backend, check=True)
        # An invalid input must fail before producing a certificate.
        repeated = data.splitlines()[0] + "\n" + data
        bad = subprocess.run([binary], input=repeated, text=True, capture_output=True,
                             env=backend)
        if bad.returncode == 0 or "Invalid bracket" not in bad.stderr:
            raise ArithmeticError("Duplicate bracket rejection failed")
    answer = fourth_bound(list(map(int, census.splitlines())), census=True)
    answer["finite_certificate"] = count.stdout.strip()
    direct = fourth_bound(list(map(int, data.splitlines())))
    direct["finite_certificate"] = result.stdout.strip()
    answer["smaller_direct_crosscheck"] = direct
    answer["duplicate_bracket_control"] = "rejected"
    if Fraction(answer["positive_lower_log_density"]) < Fraction(5954723, 6250000):
        raise ArithmeticError("The claimed lower bound did not reproduce")
    print(json.dumps(answer, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
