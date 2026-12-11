"""Count live states in the minimal Zeckendorf multiplication automaton.

The cutoff is Theorem 11 of Moradi, Rampersad and Shallit (arXiv:2603.21645).
Run without arguments to check the first 48 OEIS terms. Pass positive multipliers
to obtain their state counts. Every transition and partition operation is integral.
"""
import argparse

DIGIT_PAIRS = ((0, 0), (0, 1), (1, 0), (1, 1))
OEIS_PREFIX = (
    2, 10, 23, 40, 59, 85, 114, 146, 181, 224, 269, 318,
    371, 429, 489, 552, 621, 695, 771, 850, 935, 1024, 1115, 1213,
    1314, 1418, 1525, 1640, 1757, 1878, 2003, 2132, 2264, 2399,
    2541, 2686, 2834, 2985, 3143, 3303, 3467, 3636, 3809, 3985,
    4164, 4350, 4539, 4731,
)


def count_states(multiplier: int) -> int:
    if multiplier < 1:
        raise ValueError("a positive multiplier is required")

    # (last input, last output, constant coefficient, coefficient of phi)
    states = [(0, 0, 0, 0)]
    index = {states[0]: 0}
    successors = []
    for last_input, last_output, constant, linear in states:
        row = []
        for digit_in, digit_out in DIGIT_PAIRS:
            next_constant = linear + digit_out - multiplier * digit_in
            next_linear = constant + linear
            discrepancy = next_constant + 2 * next_linear
            if (last_input and digit_in) or (last_output and digit_out) or not (
                -multiplier <= discrepancy < 2 * multiplier
            ):
                row.append(-1)
                continue
            state = (digit_in, digit_out, next_constant, next_linear)
            if state not in index:
                index[state] = len(states)
                states.append(state)
            row.append(index[state])
        successors.append(row)

    # Index -1 is the dead state. Repeated refinement gives right-language equality.
    successors.append([-1] * 4)
    partition = [int(c + 2 * d == 0) for _, _, c, d in states] + [0]
    number_of_blocks = 2
    while True:
        blocks = {}
        refined = []
        for old_class, row in zip(partition, successors):
            signature = (old_class, *(partition[target] for target in row))
            if signature not in blocks:
                blocks[signature] = len(blocks)
            refined.append(blocks[signature])
        if len(blocks) == number_of_blocks:
            return len(blocks) - 1
        partition = refined
        number_of_blocks = len(blocks)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("multipliers", nargs="*", type=int)
    arguments = parser.parse_args()
    if arguments.multipliers:
        for n in arguments.multipliers:
            print(n, count_states(n), flush=True)
    else:
        for n, expected in enumerate(OEIS_PREFIX, start=1):
            computed = count_states(n)
            assert computed == expected, (n, computed, expected)
        print("Verified all 48 state counts in the OEIS prefix.")
