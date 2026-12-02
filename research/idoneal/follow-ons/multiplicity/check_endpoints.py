"""Check the multiplicities at every reported positive endpoint by direct divisors."""
import csv
import subprocess
import sys
from pathlib import Path


def verify(path):
    expected = {}
    with path.open() as file:
        for row in csv.DictReader(file):
            k = int(row["k"])
            for kind in ("strict", "weak"):
                for end in ("min", "max"):
                    value = row[kind + "_" + end]
                    if value:
                        expected.setdefault(int(value), {})[kind] = k
    # n + a^2 = (a+b)(a+c), with 2a <= a+b <= sqrt(n+a^2).
    # Both inequalities are strict for a < b < c.
    definition = r"""
counts(n) = {
  my(s=0,w=0);
  for(a=1,sqrtint(n\3),
    my(m=n+a^2);
    fordiv(m,u,
      if(2*a<=u && u^2<=m, w++; if(2*a<u && u^2<m, s++))
    )
  );
  print(n," ",s," ",w)
};
"""
    script = definition + "\n".join(f"counts({n})" for n in sorted(expected))
    process = subprocess.run(["gp", "-fq"], input=script + "\n", text=True,
                             capture_output=True, check=True)
    if process.stderr:
        raise RuntimeError(process.stderr)
    seen = set()
    for line in process.stdout.splitlines():
        n, strict, weak = map(int, line.split())
        for kind, result in (("strict", strict), ("weak", weak)):
            target = expected[n].get(kind)
            if target is not None and result != target:
                raise ValueError((n, kind, result, target))
        seen.add(n)
    if seen != expected.keys():
        raise ValueError("Missing endpoint result")
    print(f"Verified all extrema at {len(seen)} distinct inputs by direct divisor counts.")


if __name__ == "__main__":
    verify(Path(sys.argv[1]))
