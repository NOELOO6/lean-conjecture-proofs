"""List the local modules of a generated Lean certificate in dependency order."""
from hashlib import sha256
from pathlib import Path
import re
import sys

imports = re.compile(r"^(?:public )?(?:meta )?import (?:all )?((?:OMAStatements\.)?\w+)(?:\s|$)", re.M)
checked = {}
visiting = set()
missing = set()

def visit(name):
    if name in checked or name in missing or name in ('Mathlib', 'Lean', 'Init', 'Std'):
        return
    if name in visiting:
        raise ValueError(f"Circular imports at {name}")
    visiting.add(name)
    path = Path(name.replace(".", "/") + ".lean")
    if not path.is_file():
        missing.add(name)
    else:
        content = path.read_bytes()
        for other in imports.findall(content.decode()):
            visit(other)
        checked[name] = sha256(content).hexdigest()
    visiting.remove(name)

root = sys.argv[1]
visit(root)
if missing:
    raise SystemExit(f"{len(missing)} unresolved imports: {sorted(missing)[:12]}")
Path(root + ".sources").write_text("".join(f"{h}  {m.replace('.', '/')}.lean\n" for m,h in checked.items()))
print(f"{len(checked)} local source files for {root}")
