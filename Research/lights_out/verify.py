"""Verify the finite certificates for the Lights Out covering-radius calculation.

Run with Python 3.10 or later. All proof checks use integer arithmetic.
"""
import gzip
import json
from collections import Counter
from pathlib import Path


def column_counts(n):
    """Generate the nullspace independently by extending a candidate first row."""
    mask = (1 << n) - 1

    def chase(first):
        previous, current = 0, first
        rows = [current]
        for _ in range(n):
            previous, current = current, (
                previous ^ current ^ (current << 1) ^ (current >> 1)
            ) & mask
            rows.append(current)
        return rows

    pivots = {}
    basis = []
    for column in range(n):
        first = 1 << column
        boundary = chase(first)[-1]
        while boundary:
            lead = boundary.bit_length() - 1
            if lead not in pivots:
                pivots[lead] = boundary, first
                break
            image, source = pivots[lead]
            boundary ^= image
            first ^= source
        if not boundary:
            basis.append(chase(first)[:-1])
    counts = Counter()
    for y in range(n):
        for x in range(n):
            column = sum(((rows[y] >> x) & 1) << j for j, rows in enumerate(basis))
            counts[column] += 1
    return len(basis), counts


def odd_span(counts):
    """Express columns in coordinates for the span of the odd multiplicities."""
    coord = {0: 0}
    for v, mult in counts.items():
        if v not in coord and mult % 2:
            pivot = len(coord)
            coord.update({a ^ v: index ^ pivot for a, index in coord.items()})
    return {coord[v]: m for v, m in counts.items() if v and v in coord}, len(coord)


def character(x, v):
    return -1 if (x & v).bit_count() % 2 else 1


def check_tree(node, lo, hi, signs, bound):
    if isinstance(node, list):
        assert node
        total = 0
        combined = [0] * len(lo)
        for z, weight in node:
            assert type(z) is int and 0 <= z < len(signs)
            assert type(weight) is int and weight > 0
            total += weight
            for j, sign in enumerate(signs[z]):
                combined[j] += weight * sign
        # Any feasible vector t has M t <= bound. This positive weighted sum
        # proves that every vector in the current interval violates a row.
        minimum = sum(min(c * a, c * b) for c, a, b in zip(combined, lo, hi))
        assert minimum > bound * total
        return 1
    j, cut = node['j'], node['k']
    assert type(j) is int and 0 <= j < len(lo)
    assert type(cut) is int and lo[j] <= cut < hi[j] and (cut - lo[j]) % 2 == 0
    left = hi.copy()
    left[j] = cut
    right = lo.copy()
    right[j] = cut + 2
    return (check_tree(node['l'], lo, left, signs, bound)
            + check_tree(node['r'], right, hi, signs, bound))


def check(n, dim, zero, defect, witness):
    rank, counts = column_counts(n)
    assert rank == dim and counts[0] == zero
    active, size = odd_span(counts)
    cols = sorted(active)
    signs = [[character(x, v) for v in cols] for x in range(size)]
    assert all(int(v) in active for v in witness)
    coeff = [witness.get(str(v), 0) for v in cols]
    assert all(abs(t) <= active[v] and (t - active[v]) % 2 == 0
               for t, v in zip(coeff, cols))
    assert max(sum(a*b for a, b in zip(row, coeff)) for row in signs) == defect
    if defect == 0:
        assert all(v == 0 or m % 2 == 0 for v, m in counts.items())
        return 0
    if defect == 2:
        assert sum(active.values()) % 2 == 0 and any(m % 2 for m in active.values())
        return 0
    assert sum(active.values()) % 2 == 0
    with gzip.open(Path(__file__).with_name(f'bound-{n}.json.gz'), 'rt') as src:
        cert = json.load(src)
    bound = cert['bound']
    assert cert['n'] == n and bound == defect - 2
    # The unit vectors form an independent odd-column basis. Translating x
    # makes the coefficients of these characters positive simultaneously.
    assert all(active[1 << j] % 2 for j in range(size.bit_length()-1))
    low = [1 if v & (v-1) == 0 else -bound + (bound-active[v]) % 2 for v in cols]
    high = [bound - (bound-active[v]) % 2 for v in cols]
    return check_tree(cert['tree'], low, high, signs, bound)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O so that all certificate checks execute.')
    witnesses = json.loads(Path(__file__).with_name('witnesses.json').read_text())
    rows = [(5, 2, 5, 0), (4, 4, 0, 2), (11, 6, 9, 0),
            (9, 8, 1, 8), (16, 8, 0, 8), (29, 10, 53, 8)]
    for n, rank, zero, defect in rows:
        leaves = check(n, rank, zero, defect, witnesses[str(n)])
        print(f'{n} x {n}: dimension {rank}, zero columns {zero}, '
              f'defect {defect}, certificate leaves {leaves}', flush=True)
