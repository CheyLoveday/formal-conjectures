#!/usr/bin/env python3
"""Replay the native additions and the separate main-development additions."""
from pathlib import Path
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate"
NATIVE = ROOT / "verification/native"
OUT = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else ROOT / ".scratch/a343099-additions"
NATIVE_OUT = OUT / "native"
MAIN_OUT = OUT / "main"
BASE_PATH = os.environ.get("LEAN_PATH", "")
NATIVE_ENV = os.environ.copy()
NATIVE_ENV["LEAN_PATH"] = os.pathsep.join(map(str, [NATIVE_OUT, NATIVE,
    ROOT / "verification/root-equality", ROOT / "verification/analytic", SRC, BASE_PATH]))
MAIN_ENV = os.environ.copy()
MAIN_ENV["LEAN_PATH"] = os.pathsep.join(map(str, [ROOT, MAIN_OUT, NATIVE, SRC, BASE_PATH]))

NATIVE_DEPS = [
    "A343099.Target", "A343099.IssueReduction", "Coverage", "A343099.Arithmetic",
    "Assembly", "Constants", "OrderedEta", "PrimeNormTwo", "SplitForm",
    "StatementAudit", "SignedRepresentation", "SquarefreeAssembly", "SplitLift",
    "NonsplitLift", "Closure", "CutoffJoin", "FormReduction", "FiniteDensity",
    "RootDensity", "QuadraticRootLift", "PrimePowerRoots", "LegendreThreeSquares",
    "PintzCutoff", "FiniteConvolution",
    "FiniteHyperbola", "PeriodicSum", "JacobiCharacter", "JacobiAbel",
    "HyperbolaError", "JacobiHyperbola", "SquarefreeBoundary", "PintzJoin",
    "JacobiOddSeries", "JacobiDivisorCoefficients", "PintzInputs", "SignTransfer",
    "PrimeTransportSeed", "TransportBoundaryCount",
]
NATIVE_ADDITIONS = [
    "RootCRT", "PintzScalarBudget", "IntervalSign", "SevenEighthsPin",
    "ThresholdReduction", "JacobiCharacterBridge", "ZeroFreeIntervalAudit",
]
MAIN_ADDITIONS = {
    "BadCoreSeed": NATIVE / "BadCoreSeed.lean",
    "RootPairLower": NATIVE / "RootPairLower.lean",
    "CandidateGauss": ROOT / "verification/main/CandidateGauss.lean",
    "GaussOrbitCount": ROOT / "verification/main/GaussOrbitCount.lean",
    "SquarefreeBadCase": ROOT / "verification/main/SquarefreeBadCase.lean",
    "MinimalBadInterface": ROOT / "verification/main/MinimalBadInterface.lean",
    "InterfaceAudit": ROOT / "verification/main/InterfaceAudit.lean",
}


def build(label: str, source: Path, out: Path, env: dict, *, native: bool = False) -> None:
    dest = out / (label.replace(".", "/") + ".olean")
    dest.parent.mkdir(parents=True, exist_ok=True)
    command = ["lean"]
    if native:
        command += ["--root", str(SRC)]
    command += ["-o", str(dest), str(source)]
    print("LEAN", out.name, label, flush=True)
    result = subprocess.run(command, cwd=ROOT, env=env, text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    dest.with_suffix(".log").write_text(result.stdout)
    if result.returncode:
        print(result.stdout, end="")
        raise SystemExit(f"FAILED {label}: exit {result.returncode}")
    if result.stdout:
        print(result.stdout, end="")


# Ensure the main development's own (ignored) olean dependencies are current.
print("CHECK main", flush=True)
result = subprocess.run(["make", "check"], cwd=ROOT, env=MAIN_ENV, text=True,
                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
(OUT / "main-check.log").parent.mkdir(parents=True, exist_ok=True)
(OUT / "main-check.log").write_text(result.stdout)
if result.returncode:
    print(result.stdout, end="")
    raise SystemExit(f"FAILED make check: exit {result.returncode}")

for module in NATIVE_DEPS:
    build(module, SRC / (module.replace(".", "/") + ".lean"), NATIVE_OUT,
          NATIVE_ENV, native=True)
for module in NATIVE_ADDITIONS:
    build(module, NATIVE / (module + ".lean"), NATIVE_OUT, NATIVE_ENV)

# Independent mathematical components, without importing or bridging their
# different Jacobi-convention/collision-prone parent developments.
for label, relative in [
    ("QuatAPI", "verification/transport/QuatAPI.lean"),
    ("LandauCoeffs", "verification/analytic/LandauCoeffs.lean"),
    ("RhoBasic", "verification/root-equality/RhoBasic.lean"),
    ("RhoPrime", "verification/root-equality/RhoPrime.lean"),
    ("RhoPow", "verification/root-equality/RhoPow.lean"),
    ("Count", "verification/root-equality/Count.lean"),
    ("Main", "verification/root-equality/Main.lean"),
    ("PT5Arith", "verification/transport/PT5Arith.lean"),
    ("WallCore", "verification/transport/WallCore.lean"),
    ("WallPT5", "verification/transport/WallPT5.lean"),
    ("WallFactorPair", "verification/transport/WallFactorPair.lean"),
    ("WallSharp", "verification/transport/WallSharp.lean"),
    ("PT5WallAdapter", "verification/transport/PT5WallAdapter.lean"),
    ("PT5NativeUpper", "verification/transport/PT5NativeUpper.lean"),
    ("RootLowerBridge", "verification/root-equality/RootLowerBridge.lean"),
    ("PT5ConditionalTarget", "verification/transport/PT5ConditionalTarget.lean"),
    ("WallPremiseAudit", "verification/transport/WallPremiseAudit.lean"),
    ("PT21", "verification/transport/PT21.lean"),
    ("PT2Support", "verification/transport/PT2Support.lean"),
    ("PT22", "verification/transport/PT22.lean"),
    ("PT4NonzeroCentralizer", "verification/transport/PT4NonzeroCentralizer.lean"),
    ("Transport", "verification/transport/Transport.lean"),
    ("PureNormForm", "verification/transport/PureNormForm.lean"),
    ("PT2Normalize", "verification/transport/PT2Normalize.lean"),
    ("PT5QuaternionTarget", "verification/transport/PT5QuaternionTarget.lean"),
    ("Controls", "verification/analytic/Controls.lean"),
    ("SignObligations", "verification/analytic/SignObligations.lean"),
    ("LFunctionBridge", "verification/analytic/LFunctionBridge.lean"),
    ("RealAbelSign", "verification/analytic/RealAbelSign.lean"),
    ("PintzCore", "verification/analytic/PintzCore.lean"),
    ("PintzExport", "verification/analytic/PintzExport.lean"),
    ("PintzPoint", "verification/analytic/PintzPoint.lean"),
    ("PintzPointExport", "verification/analytic/PintzPointExport.lean"),
    ("PintzMargin", "verification/analytic/PintzMargin.lean"),
    ("PintzMarginExport", "verification/analytic/PintzMarginExport.lean"),
    ("ClassNumberGap", "verification/analytic/ClassNumberGap.lean"),
    ("PointCounterAudit", "verification/analytic/PointCounterAudit.lean"),
    ("SubOneContinuation", "verification/analytic/SubOneContinuation.lean"),
    ("RealDifferentiability", "verification/analytic/RealDifferentiability.lean"),
    ("RealMVT", "verification/analytic/RealMVT.lean"),
    ("RealMVTCorollaries", "verification/analytic/RealMVTCorollaries.lean"),
    ("SourceEst03", "verification/analytic/SourceEst03.lean"),
    ("PositiveCancel", "verification/analytic/PositiveCancel.lean"),
    ("ZeroSymmetry", "verification/analytic/ZeroSymmetry.lean"),
    ("ClassicalWindow", "verification/analytic/ClassicalWindow.lean"),
    ("ExceptionalZero", "verification/analytic/ExceptionalZero.lean"),
    ("OddIntervalAudit", "verification/analytic/OddIntervalAudit.lean"),
    ("OddIntervalDonorBridge", "verification/analytic/OddIntervalDonorBridge.lean"),
    ("OddSignInterface", "verification/analytic/OddSignInterface.lean"),
    ("OddIntervalPartialSums", "verification/analytic/OddIntervalPartialSums.lean"),
    ("PintzAudit", "verification/analytic/PintzAudit.lean"),
    ("ScalarBudget", "verification/analytic/ScalarBudget.lean"),
    ("JacobiSemantics", "verification/analytic/JacobiSemantics.lean"),
]:
    build(label, ROOT / relative, NATIVE_OUT, NATIVE_ENV)
build("InterfaceAudit", NATIVE / "InterfaceAudit.lean", NATIVE_OUT, NATIVE_ENV)
build("TargetAudit08", ROOT / "verification/analytic/TargetAudit08.lean", NATIVE_OUT, NATIVE_ENV)

# The main and native trees both declare A343099.Bad; never merge their oleans.
for module, source in MAIN_ADDITIONS.items():
    if module == "BadCoreSeed":
        build("LegendreThreeSquares", SRC / "LegendreThreeSquares.lean", MAIN_OUT, MAIN_ENV)
    build(module, source, MAIN_OUT, MAIN_ENV)

# Checked partial results using main-tree Defs/hPrim. These must not be
# co-imported with the separate native Target/OMA Bad development. The donor
# input to WallSemanticAdapter remains a hypothesis, never an imported proof.
for label, relative in [
    ("WallCore", "verification/transport/WallCore.lean"),
    ("OMAStatements.S_oeis_a004432", "verification/transport/OMAStatements/S_oeis_a004432.lean"),
    ("WallSemanticAdapter", "verification/transport/WallSemanticAdapter.lean"),
    ("WallDonorShapeCheck", "verification/transport/WallDonorShapeCheck.lean"),
    ("M2GaussChirality", "verification/gauss/M2GaussChirality.lean"),
    ("UnitFrame", "verification/gauss/UnitFrame.lean"),
    ("Card5Obstruction", "verification/gauss/Card5Obstruction.lean"),
    ("Card5Seed", "verification/gauss/Card5Seed.lean"),
    ("CoprimeDistinct", "verification/gauss/CoprimeDistinct.lean"),
    ("ExceptionBTypes", "verification/gauss/ExceptionBTypes.lean"),
    ("ExceptionalArithmetic", "verification/gauss/ExceptionalArithmetic.lean"),
    ("PrimitiveRight", "verification/gauss/PrimitiveRight.lean"),
    ("RepeatedTypeBridge", "verification/gauss/RepeatedTypeBridge.lean"),
    ("DiagCount", "verification/gauss/DiagCount.lean"),
    ("Audit", "verification/gauss/Audit.lean"),
    ("LOneConstantLedger", "verification/analytic/LOneConstantLedger.lean"),
    ("LoneArithmetic", "verification/analytic/LoneArithmetic.lean"),
]:
    build(label, ROOT / relative, MAIN_OUT, MAIN_ENV)
print(f"Separate native and main replays completed; artifacts: {OUT}")
