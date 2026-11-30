"""Disprove a rectangle packing when its top and bottom horizontal slices cannot meet."""

from collections.abc import Iterator
from functools import lru_cache
from itertools import combinations
from math import isqrt
from pathlib import Path
import argparse


def half_profiles(width: int, height: int, pieces: tuple[int, ...], *, upper: bool) -> set:
    """Enumerate profiles at the horizontal line with ordinate floor(height/2) + 1/2."""
    stop = (height - 1) // 2 if upper else height // 2
    full = (1 << len(pieces)) - 1
    starts: dict[int, int] = {}
    endings = [0] * (height + 1)
    profiles = set()

    @lru_cache(maxsize=65536)
    def starting_groups(available: int, width_needed: int) -> tuple[int, ...]:
        if width_needed == 0:
            return (0,)
        if available == 0:
            return ()
        i = available.bit_length() - 1
        bit = 1 << i
        others = available ^ bit
        smaller = starting_groups(others, width_needed)
        if pieces[i] > width_needed:
            return smaller
        return smaller + tuple(bit | group for group in starting_groups(others, width_needed - pieces[i]))

    def sweep(y: int, unused: int) -> None:
        while y <= stop and endings[y] == 0:
            y += 1
        if y > stop:
            crossing = []
            crossing_mask = 0
            for i, start in sorted(starts.items()):
                side = pieces[i]
                if start + side > stop:
                    crossing_mask |= 1 << i
                    # Express both the lower and upper records in coordinates measured from the top.
                    crossing.append((i, start if upper else height - start - side))
            wanted_upper_inventory = full ^ unused if upper else unused | crossing_mask
            profiles.add((wanted_upper_inventory, tuple(crossing)))
            return
        allowed = unused
        while allowed and pieces[allowed.bit_length() - 1] > height - y:
            allowed ^= 1 << (allowed.bit_length() - 1)
        for group in starting_groups(allowed, endings[y]):
            members = group
            while members:
                bit = members & -members
                i = bit.bit_length() - 1
                starts[i] = y
                endings[y + pieces[i]] += pieces[i]
                members ^= bit
            sweep(y + 1, unused ^ group)
            members = group
            while members:
                bit = members & -members
                i = bit.bit_length() - 1
                del starts[i]
                endings[y + pieces[i]] -= pieces[i]
                members ^= bit

    endings[0] = width
    sweep(0, full)
    return profiles


def possible_last_boxes(n: int, rows: list[frozenset[int]]) -> Iterator[tuple[int, int, tuple[int, ...]]]:
    full = frozenset(range(1, n + 1))
    residuals = set()
    for number in range(1, n // 9 + 1):
        for chosen in combinations(rows, number):
            covered = frozenset().union(*chosen)
            if sum(map(len, chosen)) != len(covered):
                continue
            if covered == full:
                raise ValueError(f'The selected small components cover 1 through {n}')
            residuals.add(tuple(sorted(full - covered)))
    for residual in sorted(residuals):
        area = sum(s * s for s in residual)
        for width in range(max(residual), isqrt(area) + 1):
            if area % width == 0:
                yield width, area // width, residual


def check(n: int, inventories: Path) -> None:
    rows = [frozenset(map(int, line.split())) for line in inventories.read_text().splitlines() if line.strip()]
    rows = [row for row in rows if len(row) <= n // 2 and max(row) <= n]
    boxes = 0
    for width, height, residual in possible_last_boxes(n, rows):
        boxes += 1
        lower = half_profiles(width, height, residual, upper=False)
        if lower and lower.intersection(half_profiles(width, height, residual, upper=True)):
            raise ValueError(f'Compatible horizontal slices at n={n}, box {width} by {height}, inventory {residual}')
    print(f'n={n}: {len(rows)} admissible small inventories, {boxes} distinct boxes, zero compatible profiles')


if __name__ == '__main__':
    args = argparse.ArgumentParser()
    args.add_argument('inventory', type=Path)
    args.add_argument('sizes', nargs='+', type=int)
    selection = args.parse_args()
    for size in selection.sizes:
        check(size, selection.inventory)
