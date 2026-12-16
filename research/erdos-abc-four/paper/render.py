"""Render the sole editable article in a temporary directory using cached TeX."""
from hashlib import sha256
from pathlib import Path
import os
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parent
src = root / "Factorials.md"
pdf = src.with_suffix(".pdf")
digest = sha256(src.read_bytes()).hexdigest()
if sys.argv[1:] not in ([], ["--check"]):
    raise SystemExit("usage: python3 paper/render.py [--check]")
with tempfile.TemporaryDirectory(prefix="factorials-") as name:
    tmp = Path(name)
    header = tmp / "header.tex"
    header.write_text(
        r"""\definecolor{ink}{HTML}{163E52}
\definecolor{sea}{HTML}{116A69}
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt plus 1pt minus 1pt}
\setlength{\emergencystretch}{1.4em}
\linespread{1.055}
\AtBeginDocument{\setlength{\parskip}{6pt plus 1pt minus 1pt}}
\raggedbottom
\widowpenalty=10000
\clubpenalty=10000
\let\baseSection\section
\renewcommand{\section}[1]{\baseSection{\texorpdfstring{\color{ink}#1}{#1}}}
\let\baseSubsection\subsection
\renewcommand{\subsection}[1]{\baseSubsection{\texorpdfstring{\color{sea}#1}{#1}}}
\AtBeginDocument{\hypersetup{urlcolor=sea,linkcolor=ink,pdfsubject={Generated reading PDF. Edit paper/Factorials.md. Build with python3 paper/render.py. SHA-256 """ + digest + "}}}\n"
    )
    cmd = ["pandoc", "-f", "markdown+tex_math_dollars", "-s", "-t", "latex",
           "--include-in-header", str(header), "-V", "geometry:margin=23mm",
           "-V", "fontsize=12pt", "-V", "papersize=a4", "-V", "mainfont=STIXGeneral",
           "-V", "mathfont=STIX Two Math", "-V", "colorlinks=true",
           str(src), "-o", "article.tex"]
    subprocess.run(cmd, cwd=tmp, check=True)
    env = dict(os.environ, SOURCE_DATE_EPOCH="1797292800")
    subprocess.run(["tectonic", "--only-cached", "--untrusted", "--keep-logs", "article.tex"],
                   cwd=tmp, env=env, check=True)
    log = (tmp / "article.log").read_text(errors="replace")
    for line in log.splitlines():
        if "Overfull" in line or "Missing character" in line:
            raise SystemExit(line)
    data = (tmp / "article.pdf").read_bytes()
    if "--check" in sys.argv:
        if data != pdf.read_bytes():
            raise SystemExit("Regeneration differs from the retained PDF")
    else:
        pdf.write_bytes(data)
    print("Source", digest, "\nPDF", sha256(data).hexdigest())
