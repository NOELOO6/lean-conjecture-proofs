"""Replay a shard of the 197 independent prime-enumeration certificates."""
from pathlib import Path
import subprocess
import sys
import tempfile

rows = Path("PacketData.lean").read_text().splitlines()
packets = [rows[i:i+3] for i in range(4, len(rows)-1, 3)]
assert len(packets) == 197 and all(len(packet) == 3 for packet in packets)
with tempfile.TemporaryDirectory(dir=".") as scratch:
    for index in range(int(sys.argv[1]), len(packets), 8):
        file = Path(scratch) / f"Check{index}.lean"
        file.write_text("\n".join(rows[:4] + packets[index] + rows[-1:]) + "\n")
        subprocess.run(["lean", "-j1", "-s", "65536", str(file)], check=True)
        print(f"Kernel checked packet {index}", flush=True)
