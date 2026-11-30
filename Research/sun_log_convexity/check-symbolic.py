"""Check the Newton expansion of Sun's Turán coefficients using exact arithmetic."""
from fractions import Fraction
from functools import cache
from math import comb, factorial

if not __debug__:
    raise SystemExit("The certificate requires Python assertions to be enabled.")


@cache
def row_coefficient(n, degree):
    return sum(
        comb(n, i) ** 2 * comb(n, degree - i) ** 2 * comb(degree, i)
        for i in range(degree + 1)
    )


@cache
def leading_coefficient(degree):
    franel = sum(comb(degree, i) ** 3 for i in range(degree + 1))
    return Fraction(franel, factorial(degree) ** 2)


def turan_coefficient(n, degree):
    return sum(
        row_coefficient(n, i) * row_coefficient(n + 2, degree - i)
        - row_coefficient(n + 1, i) * row_coefficient(n + 1, degree - i)
        for i in range(degree + 1)
    )


for degree in range(1, 101):
    weights = [leading_coefficient(i) * leading_coefficient(degree - i)
               for i in range(degree + 1)]
    expected = sum(w * (2 * (2 * i - degree) ** 2 - degree)
                   for i, w in enumerate(weights))
    lower_bound = sum(weights) * Fraction(degree, 2 * degree - 1)

    values = [turan_coefficient(n, degree) for n in range(2 * degree + 1)]
    newton = []
    while values:
        newton.append(values[0])
        values = [b - a for a, b in zip(values, values[1:])]

    assert newton[2 * degree - 1:] == [0, 0]
    assert all(value >= 0 for value in newton)
    assert expected * factorial(2 * degree - 2) == newton[2 * degree - 2]
    assert expected >= lower_bound > 0

print('Verified all Newton coefficients and leading-term bounds for degrees 1 through 100.')
