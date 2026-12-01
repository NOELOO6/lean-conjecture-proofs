"""Compare every real grid-compressed forest root with the archived numerical replay."""
from pathlib import Path
from sys import argv

root, reference, lo, hi = argv[1:]
lo, hi = int(lo), int(hi)
def read(path):
    return [tuple(map(int, row.split())) for row in Path(path).read_text().splitlines()]

def roots(rows):
    return [(x, cutoff, value) for x, cutoff, _hint, value in rows]

expected = roots(read(reference)[lo-12:hi-12])
actual = roots(read(root+".answers"))
assert len(actual) == hi-lo and actual == expected
print(f"Verified the input, cutoff and candidate loss of all {len(actual)} original roots, sum {sum(r[2] for r in actual)}", flush=True)
