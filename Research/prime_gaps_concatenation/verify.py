"""Reproduce the 121-case obstruction for the A083677 root, using integer arithmetic."""

from math import isqrt

# pi(10^e) for e=0,...,16, from OEIS A006880.
PRIME_COUNTS = (
    0, 4, 25, 168, 1229, 9592, 78498, 664579, 5761455,
    50847534, 455052511, 4118054813, 37607912018, 346065536839,
    3204941750802, 29844570422669, 279238341033925,
)
BASE = 10**16
END = BASE + 692419


def coefficients_at_boundary():
    """Only digit-length parity matters because 10 = -1 modulo 11."""
    coefficients = [0, 0]  # odd-width, even-width
    for digits in range(1, 17):
        count = PRIME_COUNTS[digits] - max(1, PRIME_COUNTS[digits - 1])
        for i, width in enumerate((1, 2)):
            sign = (-1)**digits
            if (width + digits) % 2 == 0:
                coefficients[i] = (coefficients[i] + count * sign) % 11
            elif count % 2:
                coefficients[i] = (sign - coefficients[i]) % 11
    return tuple(coefficients)


def primes_in_window():
    """Segmented Eratosthenes with an exact integer square-root limit."""
    root = isqrt(END)
    # Index i represents the odd integer 2*i+1.
    base = bytearray(b'\x01') * ((root + 1) // 2)
    base[0] = 0
    for prime in range(3, isqrt(root) + 1, 2):
        if base[prime // 2]:
            start = prime * prime // 2
            base[start::prime] = bytes((len(base) - 1 - start) // prime + 1)

    start = BASE + 1
    window = bytearray(b'\x01') * ((END - start) // 2 + 1)
    for i, present in enumerate(base):
        if present:
            prime = 2 * i + 1
            first = start + (-start % prime)
            if first % 2 == 0:
                first += prime
            if first <= END:
                j = (first - start) // 2
                window[j::prime] = bytes((len(window) - 1 - j) // prime + 1)
    return [start + 2 * i for i, present in enumerate(window) if present]


def certificate(primes):
    # The local alternating sum below starts with a minus on the odd positions.
    # It agrees with the even-width constant increment at every even offset.
    total = alternating = 0
    table = {}
    for t, prime in enumerate(primes, start=1):
        total = (total + prime) % 11
        alternating = (alternating + (-1 if t % 2 else 1) * prime) % 11
        if t % 22 == 2 and (PRIME_COUNTS[-1] + t) % 3 != 1:
            table.setdefault((total, alternating), t)
    return table


if __name__ == "__main__":
    assert coefficients_at_boundary() == (2, 0)
    primes = primes_in_window()
    assert len(primes) == 18856 and primes[-1] == END
    table = certificate(primes)
    assert len(table) == 121
    print("Gap coefficients at 10^16 modulo 11:", coefficients_at_boundary())
    print("Local primes:", len(primes), "Last:", primes[-1])
    print("Offsets for all 121 pairs of local constant increments modulo 11")
    for s in range(11):
        print(" ".join(str(table[s, h]) for h in range(11)))
