"""Cross-check both implementations and verify the proposed upper bound."""
import subprocess
import sys
import tempfile
from pathlib import Path

source = Path(__file__).resolve().parent
limit = int(sys.argv[1]) if len(sys.argv) > 1 else 1500
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    for name in ("scan", "bound"):
        subprocess.run(["c++", "-std=c++17", "-O3", str(source / (name + ".cpp")), "-o", str(work / name)], check=True)
    def rows(name, start, end):
        task = subprocess.run([str(work / name), str(start), str(end)], capture_output=True, text=True, check=True)
        data = [list(map(int, line.split())) for line in task.stdout.splitlines()]
        assert [row[0] for row in data] == list(range(start, end + 1))
        return data

    comparison_limit = min(150, limit)
    exact = {n: (size, margin) for n, size, margin in rows("scan", 1, comparison_limit)}
    assert all(margin >= 0 for size, margin in exact.values())
    for n, upper, margin, *_ in rows("bound", 4, limit):
        if n in exact:
            assert exact[n][0] <= upper, (n, exact[n][0], upper)
        else:
            assert margin >= 0, (n, upper, margin)
    print(f"Verified the conjectured bound for every integer from 1 through {limit}.")
