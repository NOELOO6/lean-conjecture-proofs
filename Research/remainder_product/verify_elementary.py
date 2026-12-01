"""Exact finite arithmetic for the elementary prime-interval proof, using only Python's standard library."""
from fractions import Fraction
from math import gcd

# (scale, shift). Each occurrence contributes once, including the second 53.
TERMS = (
    (5, 1), (7, 43), (11, 11), (13, 37), (17, 53), (19, 19), (23, 47),
    (29, 29), (31, 31), (37, 13), (41, 41), (43, 7), (47, 23), (53, 17),
    (53, 17), (59, 59), (61, 1), (67, 43), (71, 11), (73, 37), (79, 19),
    (83, 47), (89, 29), (97, 13), (101, 41),
)
GATES = (103, 163, 227, 1297, 2267, 2753) + (4001,) * 20


def count(n, s):
    """Count positive integers up to n congruent to s modulo 60, for 1 <= s < 60."""
    return (n + 60 - s) // 60


def check():
    units = [w for w in range(60) if gcd(w, 60) == 1]
    assert len(TERMS) == 25 and len(GATES) == 26
    assert all(1 <= i <= 101 and r in units for i, r in TERMS)
    for w in units:
        for n in range(4001):
            negative = sum(count(n // i, w * r % 60) for i, r in TERMS)
            wanted = int(w == 1 and n < 5)
            allowance = sum(k <= n for k in GATES)
            assert count(n, w) <= negative + wanted + allowance, (n, w)
    alpha = sum(Fraction(1, i) for i, _ in TERMS)
    mass = sum(Fraction(1, k) for k in GATES)
    main_lower = Fraction(0)
    for i, _ in TERMS:
        j = (i**64).bit_length() - 1
        assert 2**j <= i**64
        main_lower += Fraction(j * 69, 100 * 64 * 60 * i)
    assert 0 < alpha < 1 and Fraction(459, 10000) < main_lower
    assert mass < Fraction(27, 1000)
    margin = Fraction(459, 10000) - Fraction(7, 5) * Fraction(27, 1000)
    assert margin * 100000 > 26 * 9 + 27 * 17
    print(f"{len(units) * 4001} residue and cutoff pairs checked")
    print(f"linear margin >= {margin}, total square-root error <= {26 * 9 + 27 * 17}")


if __name__ == "__main__":
    check()
