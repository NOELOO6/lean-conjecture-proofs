"""Finite certificate for A401737's diagonal in the 59-row strip.

Alper Ferudun defined this array. Finite-window propagation is described in
OEIS A399521 and formalized by masmt555 in LeftToSolve PR 128309. The new
matching calculation below concerns the diagonal, not the off-diagonal strip.
"""
from collections import Counter

height, start, period = 58, 1000, 512
width = start + period + height
rows = [bytearray(width) for _ in range(height + 1)]
for y, row in enumerate(rows):
    for x in range(width):
        forbidden = {row[x-d] for d in range(1, min(x, y)+1)
                     if row[x-d] == rows[y-d][x] == rows[y-d][x-d]}
        color = 0
        while color in forbidden:
            color += 1
        row[x] = color

# One column is determined by its 58 preceding columns, processing its
# 59 entries from y=0 upward. Equality of these windows propagates forever.
for row in rows:
    assert row[start:start+height] == row[start+period:start+period+height]

counts = Counter()
for residue in range(period):
    n = start + (residue - start) % period
    matches = {row[y] for y, row in enumerate(rows) if row[y] == row[n]}
    # A match in color c forbids c on the diagonal: the earlier diagonal
    # corner and the two transposed off-diagonal corners all have that color.
    lower = 0
    while lower in matches:
        lower += 1
    counts.update(range(1, lower+1))
    if lower >= 8:
        witnesses = [next(y for y, row in enumerate(rows) if row[y] == row[n] == c)
                     for c in range(8)]
        print(residue, n, witnesses)
        assert residue in (58,122) and witnesses == [0,2,9,10,26,50,57,58]
assert list(sorted(counts.items())) == list(enumerate([512,504,472,416,368,214,71,2],1))
print('Number of residue classes certified at each threshold', dict(sorted(counts.items())))
