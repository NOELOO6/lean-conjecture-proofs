"""List missing local Lean interfaces in dependency order after restoring checked inputs."""
import re
import sys
from pathlib import Path


def missing(root, targets):
    seen = set()
    def visit(name):
        if name in seen or name == 'Mathlib' or name.startswith(('Mathlib.', 'Lean.', 'Std.')):
            return
        seen.add(name)
        if (root / (name + '.olean')).is_file():
            return
        path = root / (name + '.lean')
        if not path.is_file():
            raise FileNotFoundError(f'Missing source and checked interface for {name}')
        for dep in re.findall(r'^(?:public )?import ([A-Za-z0-9_.]+)\s*$', path.read_text(), re.M):
            yield from visit(dep)
        yield name
    for target in targets:
        yield from visit(target)


if __name__ == '__main__':
    for module in missing(Path.cwd(), sys.argv[1:]):
        print(module)
