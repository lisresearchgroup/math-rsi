"""Reconstruct one of five diameter-six graphs from its published source and saved choices."""
import argparse
import json
import lzma
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
CASES = json.loads((HERE / "cases.json").read_text())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("degree", choices=CASES)
    parser.add_argument("source", type=Path, help="published adjacency list, plain text or .xz")
    parser.add_argument("output", type=Path, help="new file for the sorted edge list")
    args = parser.parse_args()
    info = CASES[args.degree]
    if args.output.exists():
        parser.error(f"output already exists: {args.output}")
    d = HERE / args.degree
    inputs = {
        "8": [d, d / "RESULT.arms.tsv", d / "M3.pay.tsv", "0"],
        "9": [],
        "10": [d / "H9.ports", d / "GROUPS.tsv", d / "PAID_0.tsv", d / "REPAIR0.arms.tsv"],
        "12": [],
    }
    with tempfile.TemporaryDirectory(dir=args.output.parent) as temporary:
        scratch = Path(temporary)
        graph = scratch / "graph.edges"
        if args.degree == "15":
            executable = scratch / "rebuild"
            subprocess.run(["c++", "-O2", "-std=c++20", d / "rebuild.cpp", "-o", executable], check=True)
            source = args.source
            if source.suffix == ".xz":
                source = scratch / "source.txt"
                with lzma.open(args.source) as compressed, source.open("wb") as plain:
                    shutil.copyfileobj(compressed, plain)
            with graph.open("wb") as output:
                subprocess.run([executable, source, d / "TAIL1418397.recipe.tsv", "2"], stdout=output, check=True)
        else:
            builder = d / ("rebuild_k2.py" if args.degree == "10" else "rebuild.py")
            command = [sys.executable, builder, args.source, *inputs[args.degree], graph]
            if args.degree == "8":
                command.extend(["--placement", d / "PLACEMENT.tsv"])
            subprocess.run(command, check=True)
        graph.replace(args.output)
    print(f"({args.degree},6): {info['order']:,} vertices, {info['edges']:,} edges. Wrote {args.output}")


if __name__ == "__main__":
    main()
