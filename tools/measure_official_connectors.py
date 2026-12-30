#!/usr/bin/env python3
"""Measure the official connector models and store their signatures for the tests.

    python3 tools/measure_official_connectors.py

Reads the files listed in tests/test_connectors.py from reference/ (not in git, because of their licenses;
README.md says where they come from) and writes tests/official_connectors.json. Only run it when an
official model has a new version; copy the result to the other bin repository.
"""
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path[:0] = [str(REPO / "tests"), str(REPO / "tools")]
import connector_signature as cs  # noqa: E402
import test_connectors as tests  # noqa: E402


def main():
    signatures = {}
    for name, (_, _, file, matrix, measure) in {**tests.MATCHES, **tests.BOTTOMS}.items():
        triangles = cs.transform(cs.load_mesh(REPO / "reference" / file), matrix)
        signatures[name] = cs.signature(triangles, **measure)
        rays = sum(1 for rows in signatures[name] for row in rows if row)
        print(f"{name}: {rays} rays hit the part")
    lines = [f"{json.dumps(name)}: {json.dumps(value, separators=(',', ':'))}" for name, value in signatures.items()]
    tests.OFFICIAL.write_text("{\n" + ",\n".join(lines) + "\n}\n")


if __name__ == "__main__":
    main()
