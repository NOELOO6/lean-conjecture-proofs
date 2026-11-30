"""Verify the finite cases of Yang's distinct-cube conjecture, using integers only."""
from math import isqrt
from pathlib import Path
import gzip
import json

HERE = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def cube_sum(n):
    return (n * (n + 1) // 2) ** 2


def cube_root(x):
    """Largest integer whose cube is at most x."""
    if x == 0:
        return 0
    y = 1 << ((x.bit_length() + 2) // 3)
    while True:
        z = (2 * y + x // (y * y)) // 3
        if z >= y:
            return y
        y = z


def possible(count, cap, target):
    """Exact search by removing the largest remaining positive summand."""
    if cap < count or target < cube_sum(count):
        return False
    if target == cube_sum(count):
        return True
    if count == 0 or target > cube_sum(cap) - cube_sum(cap - count):
        return False
    upper = min(cap, cube_root(target - cube_sum(count - 1)))
    return any(possible(count - 1, x - 1, target - x**3)
               for x in range(count + 1, upper + 1))


def check_small(records):
    previous = None
    for n, (k, prefix, tail) in enumerate(records, 5):
        bases = list(range(1, prefix + 1)) + tail
        require(k > 0 and len(bases) == len(set(bases)) == n
                and min(bases) > 0 and sum(x**3 for x in bases) == k**3, (n, k))
        if previous is not None:
            lower = cube_root(cube_sum(n) - 1) + 1
            require(all(not possible(n, j, j**3) for j in range(lower, previous)),
                    ('smaller cube', n))
        previous = k
    require(len(records) == 103, 'small range')


def check_holes(n, k, m, holes):
    require(k > 0 and (k - 1)**3 < cube_sum(n + 1), ('size', n))
    require(m >= n and len(holes) == len(set(holes)) == m - n
            and all(1 <= x <= m for x in holes), ('holes', n))
    require(cube_sum(m) - sum(x**3 for x in holes) == k**3, ('sum', n))


def check_pairs(n, k, a, b, c, u, v):
    require(k > 0 and (k - 1)**3 < cube_sum(n + 1), ('size', n))
    require(n - 22 < b < c and u >= 246 and v >= 246, ('bases', n))
    require(a - 2 * isqrt(max(u, v)) > c, ('separation', n))
    total = (cube_sum(n - 22) + b**3 + c**3 + 10*a**3 + 10*(a+1)**3
             + 24*(a*u + (a+1)*v))
    require(total == k**3, ('pair identity', n))


def decode_pairs(n, record):
    k_offset, a_offset, b_offset, c_offset, v_block = record
    k = cube_root(cube_sum(n + 1) - 1) + 1 - k_offset
    target = k**3 - cube_sum(n - 22)
    a = cube_root((target - 2*(n-21)**3) // 20) - a_offset
    b, c = n - 21 + b_offset, n - 21 + c_offset
    difference = target - 10*a**3 - 10*(a+1)**3 - b**3 - c**3
    require(a > 0 and difference >= 0 and difference % 24 == 0, ('residue', n))
    w = difference // 24
    v = w % a + v_block * a
    u = (w - (a+1)*v) // a
    return k, a, b, c, u, v


def main():
    with gzip.open(HERE / 'initial.json.gz', 'rt') as f:
        check_small(json.load(f))
    with gzip.open(HERE / 'middle.json.gz', 'rt') as f:
        middle = json.load(f)
    require(len(middle) == 10000 - 107 + 1, 'middle range')
    for n, values in enumerate(middle, 107):
        if values[0] == 'h':
            _, k, m, *holes = values
            check_holes(n, k, m, holes)
        else:
            require(values[0] == 'p', ('record type', n))
            check_pairs(n, *values[1:])
    with gzip.open(HERE / 'paired.bin.gz', 'rb') as f:
        packed = f.read()
    require(len(packed) == 5 * (499999 - 10001 + 1), 'paired range')
    for i in range(0, len(packed), 5):
        n = 10001 + i // 5
        check_pairs(n, *decode_pairs(n, packed[i:i+5]))
    print('Checked all 102 initial comparisons and all 499893 construction indices from 107 through 499999.')


if __name__ == '__main__':
    main()
