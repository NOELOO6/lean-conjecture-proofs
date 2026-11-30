"""Regenerate and kernel-check the compact Erdős 778 K9 proof in an existing Mathlib checkout."""
import argparse
import concurrent.futures
import gzip
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
STATEMENT_SHA = '1e0e9e1840bde9b3d3af702882f0c61ae757bf56cdadbfde5d528448591add3a'
CERT_SHA = 'ad9f70224e7c33b437bce59d8005f0081a68fdc02db96fd46bb03f2290928f94'


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--project', type=Path, required=True, help='formal-conjectures checkout with Mathlib cache installed')
    p.add_argument('--statement', type=Path, required=True, help='the registered statements/erdos-778.lean')
    p.add_argument('--build', type=Path, required=True, help='new or empty directory for the rebuild')
    p.add_argument('--jobs', type=int, default=1, help='number of simultaneous Lean processes')
    args = p.parse_args()
    project = args.project.resolve()
    build = args.build.resolve()
    if args.jobs < 1:
        p.error('--jobs must be positive')
    build.mkdir(parents=True, exist_ok=True)
    if any(build.iterdir()):
        p.error('--build must be empty to ensure a clean replay')
    registered = args.statement.read_bytes()
    compact = gzip.decompress((ROOT / 'compact.txt.gz').read_bytes())
    for data, expected in ((registered, STATEMENT_SHA), (compact, CERT_SHA)):
        if hashlib.sha256(data).hexdigest() != expected:
            raise SystemExit('Input SHA-256 mismatch')
    statement = build / 'OMAStatements' / 'S_erdos_778.lean'
    statement.parent.mkdir()
    statement.write_bytes(registered)
    (build / 'compact.txt').write_bytes(compact)
    foundations = ['RamseyBridge', 'Pairing', 'Relabel', 'Interface', 'FastLeaf', 'LeafSpeed', 'Branch', 'NoFixed', 'MirrorBulk', 'Outside', 'TruthTables',
                   'FixedSixCertified', 'NineCoreCertified']
    for name in [*foundations, 'Nine']:
        shutil.copyfile(ROOT / (name + '.lean'), build / (name + '.lean'))
    subprocess.run([sys.executable, ROOT / 'leafgen.py', '--certificate', build / 'compact.txt', '--out', build], check=True)
    subprocess.run([sys.executable, ROOT / 'make_branches.py', build / 'compact.txt', build], check=True)
    # Invoke lake once to resolve both the toolchain and the dependency search path.
    lean = subprocess.check_output(['lake', 'env', 'which', 'lean'], cwd=project, text=True).strip()
    leanpath = subprocess.check_output(['lake', 'env', 'printenv', 'LEAN_PATH'], cwd=project, text=True).strip()
    paths = [str((project / x).resolve()) for x in leanpath.split(os.pathsep) if x]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build), *paths]))
    def compile_file(source):
        output = source.with_suffix('.olean')
        result = subprocess.run([lean, '-j1', '-R', str(build), '-o', str(output), str(source)],
                                cwd=project, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        source.with_suffix('.log').write_text(result.stdout)
        if result.returncode:
            raise RuntimeError(f'{source.name} failed. Read {source.with_suffix(".log")}')
        print(source.stem, flush=True)
        return result.stdout
    compile_file(statement)
    for name in foundations:
        compile_file(build / (name + '.lean'))
    shards = sorted(build.glob('Leaf[0-9][0-9][0-9].lean')) + sorted(build.glob('CheckBranches*.lean'))
    if len(shards) != 190:
        raise SystemExit(f'Expected 190 certificate modules, found {len(shards)}')
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for _ in pool.map(compile_file, shards):
            pass
    compile_file(build / 'LeafAll.lean')
    compile_file(build / 'NineTree.lean')
    log = compile_file(build / 'Nine.lean')
    expected = "'Erdos778.bob_wins_nine' depends on axioms: [propext, Classical.choice, Quot.sound]"
    if expected not in log:
        raise SystemExit(f'Unexpected final kernel axiom report. Read {build / "Nine.log"}')
    print(expected)


if __name__ == '__main__':
    main()
