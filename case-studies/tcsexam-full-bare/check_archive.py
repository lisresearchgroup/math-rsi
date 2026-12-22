"""Check frozen sources and historical receipts using only the Python standard library."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path

ARCHIVE = Path(__file__).resolve().parent / "archive"
SOURCE = ARCHIVE / "source"
TASKS = ("corners-quasipoly", "discrepancy-beyond-banaszczyk", "pcp-alphabet-soundness",
         "xor3-parallel-repetition", "lcc-exp-lb", "quantum-crypto-algorithmica")


def read(path):
    return json.loads(path.read_bytes())


def require(ok, context):
    if not ok:
        raise SystemExit(f"Mismatch: {context}")


def verify_statement(seed, proof, name):
    """Compare the fixed prefix, theorem through BEGIN, END and the entire tail."""
    def parts(data):
        lines = data.splitlines(keepends=True)
        def locate(prefix):
            hits = [i for i, line in enumerate(lines) if line.lstrip().startswith(prefix)]
            require(len(hits) == 1, (name, prefix, hits))
            return hits[0]
        fixed = locate(b"-- END OF FIXED PART")
        header = locate(b"theorem " + name)
        start = locate(b"-- CHECKPOINT " + name + b" BEGIN")
        end = locate(b"-- CHECKPOINT " + name + b" END")
        require(fixed < header < start < end, name)
        return lines[:fixed+1], lines[header:start+1], lines[end:]
    require(parts(seed) == parts(proof), name)


def main():
    inventory = read(ARCHIVE / "INVENTORY.json")
    rows = inventory["included"]
    expected = {row["path"] for row in rows}
    actual = {p.relative_to(SOURCE).as_posix() for p in SOURCE.rglob("*") if p.is_file()}
    require(len(expected) == len(rows) and expected == actual, expected ^ actual)
    for row in rows:
        path = SOURCE / row["path"]
        data = path.read_bytes()
        require(not path.is_symlink() and len(data) == row["bytes"] < 50*1024**2
                and sha256(data).hexdigest() == row["sha256"], path)
    selection = read(SOURCE / "selection.json")
    audit = read(SOURCE / "environment-audit.json")
    require(not audit["problems"] and selection["suite"] == "TCSExam-Full", "environment")
    require(tuple(t["id"] for t in selection["tasks"]) == TASKS, "six-task selection")
    require(selection["official_commit"] == inventory["official_commit"] == audit["official_commit"]
            and selection["mathrsi_commit"] == inventory["mathrsi_commit"], "commits")
    tokens = Counter()
    for task in selection["tasks"]:
        name = task["id"]
        root = SOURCE / name
        verdict = read(root / "acceptance.json")
        result = read(root / "result.json")
        run = read(root / "run.json")
        require(all(result[k] == v for k, v in run.items()), name + " run configuration")
        require(verdict["task"] == run["task"] == name and task["scaffold"] == "bare-proof", name)
        require(task["development_seconds"] == verdict["development_budget_seconds"] == 43200, name)
        for key in ("mathlib_commit", "official_commit", "lean"):
            require(verdict[key] == selection[key], (name, key))
        for key in ("development_seconds", "model", "effort"):
            require(verdict[key] == result[key], (name, key))
        for file, digest in task["seed_sha256"].items():
            require(sha256((root / "app" / file).read_bytes()).hexdigest() == digest, (name, file))
        proof = (root / "Basic.lean").read_bytes()
        verify_statement((root / "app/Task/Basic.lean").read_bytes(), proof,
                         verdict["theorem"].split(".")[-1].encode())
        logs = root / "verifier"
        digest = sha256(proof).hexdigest()
        submitted = {"path": "Task/Basic.lean", "sha256": digest, "bytes": len(proof)}
        require(read(logs / "submission-manifest.json") == {"policy": "basic-only", "files": [submitted]}
                and digest == verdict["submitted_and_archived_sha256"] and len(proof) == verdict["bytes"], name)
        require(result["verifier"] == verdict["official_verifier"] == {"exit_code": 0, "reward": 1}
                and verdict["assembly_full"] is True and float((logs / "reward.txt").read_text()) == 1
                and "assembly_full=True" in (logs / "stdout.log").read_text(), name + " reward")
        usage = Counter()
        for thread in result["session_usage"].values():
            usage.update(thread["usage"])
        count = sum(e["kind"] == "native" and e["task"] == name for e in inventory["local_only"])
        require(count == len(result["session_usage"]) == verdict["recorded_sessions"]
                and dict(usage) == verdict["summed_session_token_usage"]
                and usage["input_tokens"] + usage["output_tokens"] == usage["total_tokens"], name + " usage")
        tokens.update(usage)
        print(f"{name}: {digest[:12]}  reward=1  sessions={count}  tokens={usage['total_tokens']:,}")
    print(f"{len(rows)} files, {len(TASKS)} historical receipts, {tokens['total_tokens']:,} tokens "
          f"({tokens['cached_input_tokens']:,} cached input). No Lean invocation.")


if __name__ == "__main__":
    main()
