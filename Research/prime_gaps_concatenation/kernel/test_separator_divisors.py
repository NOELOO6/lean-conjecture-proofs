"""Compare every reported divisor with a directly constructed prime string."""
from math import isqrt
from pathlib import Path
from subprocess import run
from sys import argv
from tempfile import TemporaryDirectory

primes = [n for n in range(2, 10001) if all(n % k for k in range(2, isqrt(n)+1))]
with TemporaryDirectory() as directory:
    path = Path(directory) / "divisors.txt"
    for width in (1, 2, 3):
        run([argv[1], "20", "71", str(width), "10000", str(path)], check=True)
        rows = [tuple(map(int, line.split())) for line in path.read_text().splitlines()]
        assert [k for k, _ in rows] == list(range(0 if width == 1 else 10**(width-1), 10**width))
        for k, d in rows:
            value = int(str(k).join(map(str, primes[:20])))
            assert d == next((p for p in primes if value % p == 0), 0)
