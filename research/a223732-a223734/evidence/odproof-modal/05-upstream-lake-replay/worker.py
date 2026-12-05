"""Run only the existing upstream Lake comparator on the retained exports."""
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
from tempfile import TemporaryDirectory
import time


ROOT = Path("/evidence")
INPUTS = ROOT / "inputs"
RESULT = ROOT / "result"
LEAN = Path("/opt/lean/bin")


def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def describe(path):
    with path.open("rb") as stream:
        return {"sha256": hashlib.file_digest(stream, "sha256").hexdigest(),
                "bytes": os.fstat(stream.fileno()).st_size}


def write(path, value):
    raw = (json.dumps(value, sort_keys=True, indent=2) + "\n").encode()
    with path.open("xb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())


def event(name, **fields):
    print(json.dumps({"event": name, "observed_utc": now(), **fields}), flush=True)


def checked_inputs(request):
    observed = {}
    for role, expected in request["inputs"].items():
        path = INPUTS / expected["file"]
        entry = describe(path)
        if entry != {key: expected[key] for key in ("sha256", "bytes")}:
            raise ValueError(f"Exact input differs: {role}")
        observed[role] = entry
    return observed


def comparator_command(scratch):
    return [
        "/usr/bin/bwrap", "--unshare-user", "--unshare-pid", "--unshare-net",
        "--unshare-ipc", "--unshare-uts", "--unshare-cgroup", "--disable-userns",
        "--cap-drop", "ALL", "--new-session", "--die-with-parent", "--clearenv",
        "--setenv", "LANG", "C", "--setenv", "HOME", "/work/home",
        "--setenv", "TMPDIR", "/work/tmp", "--ro-bind", "/usr", "/usr",
        "--symlink", "usr/bin", "/bin", "--symlink", "usr/lib", "/lib",
        "--symlink", "usr/lib64", "/lib64", "--proc", "/proc", "--dir", "/dev",
        "--dev-bind", "/dev/null", "/dev/null", "--dev-bind", "/dev/zero", "/dev/zero",
        "--dev-bind", "/dev/urandom", "/dev/urandom", "--bind", str(scratch), "/work",
        "--ro-bind", "/opt/lean", "/opt/lean",
        "--ro-bind", str(INPUTS / "inspector_driver.py"), "/inspector_driver.py",
        "--ro-bind", str(INPUTS / "candidate.ndjson"), "/inputs/export.ndjson",
        "--ro-bind", str(INPUTS / "reference.ndjson"), "/inputs/reference.ndjson",
        "--ro-bind", str(INPUTS / "comparator.json"), "/inputs/upstream.json",
        "--dir", "/work/home", "--dir", "/work/tmp",
        "--setenv", "PATH", "/opt/lean/bin:/usr/local/bin:/usr/bin:/bin",
        "--setenv", "LEAN_ABORT_ON_PANIC", "1", "--setenv", "LEAN_NUM_THREADS", "1",
        "--setenv", "LEAN_STACK_SIZE_KB", "16384",
        "--remount-ro", "/", "--chdir", "/work",
        "--", "/usr/bin/python3", "-I", "-B", "/inspector_driver.py", "upstream-comparator",
    ]


def run():
    request_file = INPUTS / "request.json"
    request = json.loads(request_file.read_bytes())
    RESULT.mkdir()
    start = time.monotonic()
    receipt = {
        "kind": "UPSTREAM_LAKE_COMPARATOR_REPLAY_V1",
        "run_id": request["run_id"],
        "request_sha256": describe(request_file)["sha256"],
        "original_run_id": request["original_run_id"],
        "original_receipt_sha256": request["original_receipt_sha256"],
        "started_utc": now(),
    }
    try:
        if describe(Path(__file__))["sha256"] != request["worker_sha256"]:
            raise ValueError("Exact wrapper bytes differ")
        receipt["inputs_before"] = checked_inputs(request)
        receipt["tools"] = {name: describe(LEAN / name) for name in request["tools"]}
        for name, digest in request["tools"].items():
            if receipt["tools"][name]["sha256"] != digest:
                raise ValueError(f"Exact runtime tool differs: {name}")
        receipt["tools"]["nanoda_bin"] = describe(LEAN / "nanoda_bin")
        with TemporaryDirectory(prefix="comparator-") as scratch:
            receipt["argv"] = comparator_command(scratch)
            with (RESULT / "stdout.bin").open("xb", buffering=0) as stdout, (
                RESULT / "stderr.bin"
            ).open("xb", buffering=0) as stderr:
                child = subprocess.Popen(
                    receipt["argv"], stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr,
                )
                event("comparator-started", run_id=request["run_id"], pid=child.pid)
                while child.poll() is None:
                    time.sleep(30)
                    event("comparator-progress", run_id=request["run_id"],
                          stdout_bytes=os.fstat(stdout.fileno()).st_size,
                          stderr_bytes=os.fstat(stderr.fileno()).st_size,
                          elapsed_seconds=round(time.monotonic() - start, 3))
                receipt["returncode"] = child.wait()
                for stream in (stdout, stderr):
                    os.fsync(stream.fileno())
        receipt["inputs_after"] = checked_inputs(request)
        receipt["usage"] = {"maximum_rss_kib": resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss}
        receipt["status"] = "PASS" if receipt["returncode"] == 0 else "INCOMPLETE"
    except (OSError, ValueError, subprocess.SubprocessError) as error:
        receipt["error"] = str(error)
        receipt["status"] = "INCOMPLETE"
    receipt["finished_utc"] = now()
    receipt["elapsed_seconds"] = round(time.monotonic() - start, 3)
    receipt["logs"] = {
        name: describe(RESULT / name) for name in ("stdout.bin", "stderr.bin")
        if (RESULT / name).is_file()
    }
    write(RESULT / "receipt.json", receipt)
    subprocess.run(["/usr/bin/sync", str(ROOT)], check=True)
    committed = {"run_id": request["run_id"],
                 "receipt_sha256": describe(RESULT / "receipt.json")["sha256"]}
    write(RESULT / "complete.json", committed)
    subprocess.run(["/usr/bin/sync", str(ROOT)], check=True)
    event("receipt-committed", status=receipt["status"], **committed)
    return 0 if receipt["status"] == "PASS" else 3


if __name__ == "__main__":
    raise SystemExit(run())
