"""Count unsigned discriminant-admissible permutations, including repeated roots."""

from argparse import ArgumentParser
from math import isqrt


def count_orders(n: int) -> tuple[int, int]:
    """Return the counts for square and strictly positive square discriminants."""
    if n <= 1:
        return 1, 1

    def square(value: int) -> bool:
        return value >= 0 and isqrt(value) ** 2 == value

    numbers = range(1, n + 1)
    successors = {}
    for first in numbers:
        for middle in numbers:
            if first == middle:
                continue
            choices = []
            for last in numbers:
                if last in (first, middle):
                    continue
                product = 4 * first * last
                lower = middle**2 - product
                upper_is_square = square(middle**2 + product)
                if square(lower) or upper_is_square:
                    choices.append((last, lower != 0 or upper_is_square))
            successors[first, middle] = choices

    complete = (1 << n) - 1
    def extend(first, middle, used, admits_distinct_roots):
        if used == complete:
            return 1, int(admits_distinct_roots)
        total = strict = 0
        for last, positive_square in successors[first, middle]:
            bit = 1 << (last - 1)
            if not used & bit:
                a, b = extend(middle, last, used | bit, admits_distinct_roots and positive_square)
                total += a
                strict += b
        return total, strict

    total = strict = 0
    for first, middle in successors:
        bits = (1 << (first - 1)) | (1 << (middle - 1))
        a, b = extend(first, middle, bits, True)
        total += a
        strict += b
    return total, strict


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int, help="number of positive magnitudes")
    args = parser.parse_args()
    if args.n < 0:
        parser.error("n must be nonnegative")
    weak, strict = count_orders(args.n)
    print(f"n = {args.n}, repeated roots allowed = {weak}, distinct roots required = {strict}")
