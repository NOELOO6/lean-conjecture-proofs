"""Verify the A400888 progression certificate using Python's standard library.

The derivation from the column words and the normalized invariant is in A400888.md.
Run with python3 A400888_cover.py.
"""

from fractions import Fraction
from functools import cache
from math import gcd, isqrt, prod


BOUND_FACTORS = {
    8: [2, 2, 2, 37, 461323],
    10: [2, 7, 7230763679],
    11: [103, 1496227],
    14: [2, 78372203288327587],
    16: [2, 2, 2, 2, 53, 709, 493995358266383],
    17: [3, 19, 118097768161361],
    20: [2, 2, 526744337039079587129414059],
    23: [5, 59, 619, 100501, 8882831, 16009261],
}

PRIME_CERTIFICATES = {
    1433: (3, [2, 2, 2, 179]),
    1447: (3, [2, 3, 241]),
    1471: (6, [2, 3, 5, 7, 7]),
    2857: (11, [2, 2, 2, 3, 7, 17]),
    3511: (7, [2, 3, 3, 3, 5, 13]),
    4271: (7, [2, 5, 7, 61]),
    4447: (3, [2, 3, 3, 13, 19]),
    8543: (5, [2, 4271]),
    8599: (3, [2, 3, 1433]),
    9629: (2, [2, 2, 29, 83]),
    10259: (2, [2, 23, 223]),
    10859: (2, [2, 61, 89]),
    18461: (2, [2, 2, 5, 13, 71]),
    79997: (2, [2, 2, 7, 2857]),
    82073: (3, [2, 2, 2, 10259]),
    100501: (2, [2, 2, 3, 5, 5, 5, 67]),
    266821: (2, [2, 2, 3, 5, 4447]),
    327023: (5, [2, 113, 1447]),
    461323: (2, [2, 3, 3, 3, 8543]),
    1496227: (3, [2, 3, 29, 8599]),
    2399911: (3, [2, 3, 5, 79997]),
    7741717: (2, [2, 2, 3, 67, 9629]),
    8882831: (11, [2, 5, 11, 23, 3511]),
    16009261: (6, [2, 2, 3, 5, 266821]),
    71430503: (5, [2, 11, 13, 23, 10859]),
    1831541069: (2, [2, 2, 7, 797, 82073]),
    3663082139: (2, [2, 1831541069]),
    7230763679: (23, [2, 467, 7741717]),
    24461974447: (3, [2, 3, 7, 13, 137, 327023]),
    96145457039: (7, [2, 673, 71430503]),
    10101484589389: (2, [2, 2, 3, 19, 18461, 2399911]),
    40405938357557: (2, [2, 2, 10101484589389]),
    118097768161361: (3, [2, 2, 2, 2, 5, 13, 31, 3663082139]),
    242435630145343: (3, [2, 3, 40405938357557]),
    493995358266383: (5, [2, 7, 367, 96145457039]),
    20364592932208813: (6, [2, 2, 3, 7, 242435630145343]),
    78372203288327587: (11, [2, 3, 3, 11, 11, 1471, 24461974447]),
    100447051304172308758469: (2, [2, 2, 29, 101, 421, 20364592932208813]),
    200894102608344617516939: (2, [2, 100447051304172308758469]),
    526744337039079587129414059: (3, [2, 3, 19, 23, 200894102608344617516939]),
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


@cache
def check_prime(p):
    if p < 1000:
        require(p >= 2 and all(p % d for d in range(2, isqrt(p) + 1)), f"Composite factor {p}")
        return
    generator, factors = PRIME_CERTIFICATES[p]
    require(prod(factors) == p - 1, f"Incomplete factorization of {p}-1")
    for q in set(factors):
        check_prime(q)
        require(pow(generator, (p - 1) // q, p) != 1, f"Order test failed for {p} at {q}")
    require(pow(generator, p - 1, p) == 1, f"Fermat test failed for {p}")


def coordinates(z, pairs, modulus=None):
    """Return the two corrected coordinates after division by the run length."""
    x = y = 0
    for _ in range(pairs):
        y += 1 + z * x
        x += 1 + z * y
        if modulus is not None:
            x %= modulus
            y %= modulus
    return x - y - pairs, y + pairs


def bad_residues(pairs, factors):
    a, b = coordinates(Fraction(2, pairs - 1), pairs)
    require(gcd(a.numerator, b.numerator) == prod(factors), "Incomplete numerator factorization")
    for p in set(factors):
        check_prime(p)

    # The invariant determines the only possible root modulo p unless
    # p divides 2*h*(h-1). These small primes can be tested directly.
    exceptional = 2 * pairs * (pairs - 1)
    small = {p for p in range(2, pairs + 1) if exceptional % p == 0
             and all(p % d for d in range(2, isqrt(p) + 1))}
    result = set()
    for p in set(factors) | small:
        roots = range(p) if p in small else (2 * pow(pairs - 1, -1, p) % p,)
        for root in roots:
            a, b = coordinates(root, pairs, p)
            if a % p == b % p == 0:
                result.add((root, p))
    return result


def intersect(left, right):
    """Intersect two congruences, returning the least representative and period."""
    a, m = left
    b, n = right
    g = gcd(m, n)
    if (b - a) % g:
        return None
    modulus = n // g
    k = ((b - a) // g) * pow(m // g, -1, modulus) % modulus
    return a + m * k, m * modulus


def verify():
    remaining = {(185997, 999990)}
    for pairs in (20, 8, 10, 11, 14, 16, 17, 23):
        bad = bad_residues(pairs, BOUND_FACTORS[pairs])
        remaining = {joint for old in remaining for new in bad
                     if (joint := intersect(old, new)) is not None}
        if pairs == 20:
            require(remaining == {(332454106131105722434028119248627,
                                   526739069595709196333542764859410)}, "40-run certificate mismatch")
    first = min(a for a, _ in remaining)
    require(len(remaining) == 972 and first == 137597724743615513351641837888373252445245410711467,
            "Unexpected simultaneous obstruction")
    return first


if __name__ == "__main__":
    print(f"Every positive target below {verify():,} has a witness.")
