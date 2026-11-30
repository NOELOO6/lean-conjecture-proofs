"""Compare the surviving triples with Tables 4 and 5 of Cooper, Huber and Opoku."""
import argparse
from pathlib import Path


def listed_triples(bound):
    triples = {
        (0, -2, 1), (1, 0, 0), (-2, 0, 0), (0, 1, -2),
        (1, -4, 0), (0, 2, 1), (-4, 1, 2), (2, 0, -4),
        (0, -5, 1), (1, 3, 0), (-5, 0, 3), (3, 1, -5),
    }
    for m in range(bound + 1):
        odd, even = 2 * m + 1, -2 * m - 2
        triples.update(((0, even, odd), (odd, 0, 0), (even, 0, 0), (0, odd, even)))
    return {t for t in triples if all(abs(v) <= bound for v in t)}


def read_survivors(path):
    return {tuple(map(int, line.split())) for line in path.read_text().splitlines()}


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("bound", type=int)
parser.add_argument("outputs", type=Path, nargs="+")
args = parser.parse_args()
listed = listed_triples(args.bound)
survivors = set.intersection(*(read_survivors(p) for p in args.outputs))
print("Box bound:", args.bound)
print("Triples examined:", (2 * args.bound + 1) ** 3)
print("Listed triples:", len(listed))
print("Listed triples missed:", sorted(listed - survivors))
print("Unlisted survivors:", sorted(survivors - listed))
raise SystemExit(survivors != listed)
