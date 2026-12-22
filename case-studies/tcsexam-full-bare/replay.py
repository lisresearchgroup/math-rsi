"""Replay one saved submission with the pinned official Linux grader, offline."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parent / "archive/source"


def git(repo, *args):
    return subprocess.check_output(["git", "-C", repo, *args]).decode().strip()


def main():
    selection = json.loads((SOURCE / "selection.json").read_text())
    tasks = {x["id"]: x for x in selection["tasks"]}
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("task", choices=tasks)
    for key in ("official", "lean", "mathlib", "trusted", "output"):
        parser.add_argument("--" + key, type=Path, required=True)
    args = parser.parse_args()
    item = tasks[args.task]
    root = SOURCE / args.task
    sha = selection["official_commit"]
    if git(args.mathlib, "rev-parse", "HEAD") != selection["mathlib_commit"]:
        raise SystemExit("Use the pinned Mathlib checkout")
    if not (args.mathlib / ".lake/build/lib/lean/Mathlib.olean").is_file():
        raise SystemExit("Mathlib needs a populated build cache")
    if not (args.trusted / ".lake/packages").is_dir():
        raise SystemExit("Provide the prepared trusted app with its Lake dependencies")
    for name, expected in item["seed_sha256"].items():
        for app in (root / "app", args.trusted):
            if hashlib.sha256((app / name).read_bytes()).hexdigest() != expected:
                raise SystemExit(f"Unexpected seed file in {app}: {name}")
    manifest = (root / "verifier/submission-manifest.json").read_bytes()
    proof = root / "Basic.lean"
    if hashlib.sha256(proof.read_bytes()).hexdigest() != json.loads(manifest)["files"][0]["sha256"]:
        raise SystemExit("Submission hash mismatch")
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        tests = work / "tests"
        tests.mkdir()
        prefix = f"tasks/theorem/{args.task}/tests"
        with subprocess.Popen(["git", "-C", args.official, "archive", sha + ":" + prefix],
                              stdout=subprocess.PIPE) as archive:
            subprocess.run(["tar", "-x", "-C", tests], stdin=archive.stdout, check=True)
            if archive.wait():
                raise SystemExit("Could not extract the pinned tests")
        app = work / "app"
        shutil.copytree(root / "app", app)
        shutil.copyfile(proof, app / "Task/Basic.lean")
        scratch = work / "scratch"
        scratch.mkdir()
        cpu = ",".join(map(str, sorted(os.sched_getaffinity(0))[:4]))
        cmd = [
            "taskset", "-c", cpu, "bwrap", "--unshare-all", "--die-with-parent", "--clearenv",
            "--ro-bind", "/usr", "/usr", "--symlink", "usr/lib", "/lib",
            "--symlink", "usr/lib64", "/lib64", "--symlink", "usr/bin", "/bin",
            "--proc", "/proc", "--dev", "/dev", "--bind", scratch, "/tmp",
            "--ro-bind", args.lean.resolve(), "/opt/lean",
            "--ro-bind", args.mathlib.resolve(), "/opt/lean-lib/mathlib4",
            "--dir", "/home/agent", "--setenv", "HOME", "/home/agent",
            "--setenv", "PATH", "/opt/lean/bin:/usr/bin:/bin",
            "--setenv", "LANG", "C.UTF-8", "--setenv", "TERM", "dumb",
            "--ro-bind", app, "/app", "--ro-bind", args.trusted.resolve(), "/opt/tcsexam-trusted-app",
            "--ro-bind", tests, "/tests", "--bind", output, "/logs/verifier",
            "--chdir", "/app", "/tests/test.sh",
        ]
        with (output / "stdout.log").open("w") as out, (output / "stderr.log").open("w") as err:
            proc = subprocess.run(cmd, stdout=out, stderr=err, timeout=item["verifier_seconds"])
        (output / "exit-code.txt").write_text(str(proc.returncode) + "\n")
        print((output / "stdout.log").read_text(), end="")
        proc.check_returncode()
        if json.loads((output / "submission-manifest.json").read_bytes()) != json.loads(manifest):
            raise SystemExit("New submission manifest differs from the archive")
        if float((output / "reward.txt").read_text()) != 1:
            raise SystemExit("Official reward differs from 1.0")


if __name__ == "__main__":
    main()
