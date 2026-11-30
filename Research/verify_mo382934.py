"""Check the fourteen finite identities for MathOverflow 382934 with integer arithmetic."""
from collections import defaultdict
from pathlib import Path
import re
import sys

SCALE = 1_000_000
EXPECTED = (221173, 276667, 495006, 642949, 558431, 289040, 234266)


def recurrence(time, component):
    """Return (time, component, Laurent exponent, integer coefficient)."""
    if component == 0:
        return ((time + 1, 0, 0, 1), (time - 1, 0, 1, -1),
                (time, 0, -1, -1), (time, 1, -1, -time))
    return ((time + 1, 1, 0, 1), (time - 1, 1, -1, -1),
            (time, 1, 1, -1), (time, 0, 1, time))


def check(proof):
    text = proof.read_text()
    for target in range(14):
        flat = re.search(rf"private def w{target} : Array ℤ := #\[([^\]]*)\]", text)
        packed = re.search(rf"private def w{target} : Array ℕ := #\[([^\]]*)\]", text)
        if flat is not None:
            integers = [int(item) for item in flat[1].split(",")]
        elif packed is not None:
            rows = [int(item) for item in packed[1].split(",")]
            if any(row < 0 or row.bit_length() > 820 for row in rows):
                raise ValueError(f"Invalid packed row in table {target}")
            integers = [((row >> (20 * j)) % 1048576) - 524288
                        for row in rows for j in range(41)]
        else:
            raise ValueError(f"Missing weight table {target}")
        if len(integers) != 9 * 2 * 41:
            raise ValueError(f"Invalid size for weight table {target}")
        residual = defaultdict(int)
        target_time, target_component = target // 2 - 3, target % 2
        residual[target_time, target_component, 0] = SCALE
        weights = iter(integers)
        for time in range(-4, 5):
            for component in range(2):
                terms = recurrence(time, component)
                for exponent in range(-20, 21):
                    weight = next(weights)
                    for index, variable, shift, coefficient in terms:
                        residual[index, variable, exponent + shift] -= weight * coefficient
        total = sum(abs(value) for value in residual.values())
        if total != EXPECTED[target // 2] or total >= SCALE:
            raise ValueError(f"Certificate {target} has residual norm {total}")
        print(f"{'ab'[target_component]}({target_time:+d})  {total} / {SCALE}")


if __name__ == "__main__":
    default = Path(__file__).resolve().parents[1] / "Conjectures" / "MO382934.lean"
    check(Path(sys.argv[1]) if len(sys.argv) == 2 else default)
