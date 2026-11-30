"""Rebuild the eight-move K10 theorem from its Lean sources, in dependency order."""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parent
STATEMENT_SHA = '1e0e9e1840bde9b3d3af702882f0c61ae757bf56cdadbfde5d528448591add3a'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project', type=Path, required=True, help='cached formal-conjectures checkout')
    parser.add_argument('--statement', type=Path, required=True, help='registered statements/erdos-778.lean')
    parser.add_argument('--build', type=Path, required=True, help='new or empty build directory')
    args = parser.parse_args()
    project, build = args.project.resolve(), args.build.resolve()
    data = args.statement.read_bytes()
    if hashlib.sha256(data).hexdigest() != STATEMENT_SHA:
        raise SystemExit('The registered statement differs from the verified input.')
    build.mkdir(parents=True, exist_ok=True)
    if any(build.iterdir()):
        raise SystemExit('Use an empty build directory.')
    statement = build / 'OMAStatements' / 'S_erdos_778.lean'
    statement.parent.mkdir()
    statement.write_bytes(data)
    lean = subprocess.check_output(['lake', 'env', 'which', 'lean'], cwd=project, text=True).strip()
    path = subprocess.check_output(['lake', 'env', 'printenv', 'LEAN_PATH'], cwd=project, text=True).strip()
    libs = [str((project / item).resolve()) for item in path.split(os.pathsep) if item]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build), *libs]))
    names = (['RamseyBridge', 'Pairing', 'Relabel', 'TimedPairing', 'TenData']
             + sorted(p.stem for p in ROOT.glob('TenInc[0-9][0-9].lean'))
             + ['TenInterface', 'TenBranch', 'TenNodes000', 'TimedChecks']
             + sorted(p.stem for p in ROOT.glob('TenLeaf[0-9][0-9].lean'))
             + ['TenLeaves', 'TenTimed'])
    for name in names:
        shutil.copyfile(ROOT / (name + '.lean'), build / (name + '.lean'))
    for src in [statement, *(build / (name + '.lean') for name in names)]:
        result = subprocess.run([lean, '-j1', '-R', str(build), '-o', str(src.with_suffix('.olean')), str(src)],
                                cwd=project, env=env, text=True, capture_output=True)
        log = result.stdout + result.stderr
        src.with_suffix('.log').write_text(log)
        if result.returncode:
            raise SystemExit(f'Lean rejected {src.name}. See {src.with_suffix(".log")}')
        print(src.stem, flush=True)
    if "'Erdos778.Ten.maker_no_four_by_eight' depends on axioms: [propext, Classical.choice, Quot.sound]" not in log:
        raise SystemExit('Unexpected final axiom audit.')
    print(log.strip())


if __name__ == '__main__':
    main()
