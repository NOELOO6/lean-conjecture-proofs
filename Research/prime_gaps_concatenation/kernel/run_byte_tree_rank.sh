#!/usr/bin/env bash
# Build zero-copy inductive ByteTree14P52480W64 (certified against 46795406761's ByteRank14P52480W64End)
# and certify all 1,800,836 P16 lower cubic deletions at high parallelism.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
stem="ByteTree14P52480W64"
cap=100761598
ns="SharedLower16"

check() {
  local m=$1
  local mem=${2:-6200}
  echo "Checking $m (-M $mem)"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
}

case "$op" in
  gate)
    for f in inputs high-inputs-16 fast-16; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
    tar xzf "$RUNNER_TEMP/table/byte-oracle-table.tgz"
    tar xzf "$RUNNER_TEMP/verified/byte-oracle-verified.tgz"
    tar xzf "$RUNNER_TEMP/lower-math/lower-math-data.tgz"

    check WordTree 4000
    python3 render_byte_tree.py . 14 52480 64 256
    xargs -r -P 4 -n 1 bash -c 'set -eu; lean -j1 -M 3200 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < "${stem}-data.txt"
    check "${stem}Table" 6200
    xargs -r -P 4 -n 1 bash -c 'set -eu; lean -j1 -M 3600 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < "${stem}-eqs.txt"
    check "${stem}End" 12000

    # Save certified ByteTree oracle bundle
    sha256sum WordTree.lean "${stem}"*.lean > "${stem}.sha256"
    tar czf "$RUNNER_TEMP/verified-byte-tree-100m.tgz" -- WordTree.lean WordTree.olean "${stem}"*.lean "${stem}"*.olean "${stem}.sha256"

    # Wire SharedLower16RankOracle & SharedLower16RankTest to zero-copy ByteTree14P52480W64Table
    cat > "${ns}RankOracle.lean" <<EOF
import ${stem}Table
namespace FiroozCount.${ns}
def rank := ${stem}.pc
end FiroozCount.${ns}
EOF
    cat > "${ns}RankTest.lean" <<EOF
import ${ns}lossTable
import Lmo16Index
import Quick16Rank
import ${ns}RankOracle
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.${ns}
def rankTest (i : ℕ) := deletionCheck (fun _ _ => none) rank Lmo16.numericRank Lmo16.atPrime ${cap} 861772 ((lossWord i) >>> 160) (deletions i)
end FiroozCount.${ns}
EOF
    check "${ns}RankOracle" 6200
    check "${ns}RankTest" 6200
    lean -j1 -M 6200 --run ListSieveImports.lean . "${ns}RankTest" > "$RUNNER_TEMP/Rank-modules.txt"

    python3 - "$ns" "$RUNNER_TEMP" <<'PY'
import json, math, os, statistics, subprocess, sys, time
from pathlib import Path
from bounded_shared_lower_plan import package
ns, work = sys.argv[1], Path(sys.argv[2])
modules = Path(f'{ns}-Rank-checks.txt').read_text().split()
sample = sorted({0, len(modules)//4, len(modules)//2, 3*len(modules)//4, len(modules)-1})
times = []
max_kb = 0
for i in sample:
    m = modules[i]
    t0 = time.monotonic()
    p = subprocess.run(['/usr/bin/time', '-f', 'MAXRSS=%M', 'lean', '-j1', '-M', '11500', '-s', '65536', '-o', m + '.olean', m + '.lean'],
                       capture_output=True, text=True)
    dt = time.monotonic() - t0
    if p.returncode != 0:
        print(p.stdout, p.stderr, flush=True)
        raise SystemExit(p.returncode)
    rss = 0
    for line in (p.stderr + '\n' + p.stdout).splitlines():
        if line.startswith('MAXRSS='):
            rss = int(line.split('=')[1])
            max_kb = max(max_kb, rss)
    times.append(dt)
    print(f'{m} checked in {dt:.3f}s (rss_kb={rss}, max_kb={max_kb})', flush=True)
if max_kb <= 3200000:
    procs, mem = 4, 3800
elif max_kb <= 4400000:
    procs, mem = 3, 4900
elif max_kb <= 6800000:
    procs, mem = 2, 7200
else:
    procs, mem = 1, 12500
remaining = len(modules) - len(sample)
per_mod = max(max(times) * 0.75, statistics.median(times)) * 1.35 / procs
parts = min(48, max(4, math.ceil(remaining * per_mod / (45 * 60))))
plan = {
    'family': 'ByteTreeRank', 'modules': len(modules), 'procs': procs, 'mem_mb': mem,
    'max_rss_kb': max_kb,
    'samples': dict(zip([modules[i] for i in sample], times)),
    'shards': parts,
}
(work / 'ByteTreeRank-plan.json').write_text(json.dumps(plan, indent=2) + '\n')
print(json.dumps(plan, indent=2), flush=True)
out = os.environ.get('GITHUB_OUTPUT')
if out:
    with open(out, 'a') as f:
        f.write('matrix=' + json.dumps(list(range(parts))) + '\n')
        f.write(f'nparts={parts}\n')
        f.write(f'procs={procs}\n')
        f.write(f'mem={mem}\n')
names = (work / 'Rank-modules.txt').read_text().split()
generated = [*Path('.').glob(ns + 'Rank*.lean'), *Path('.').glob(ns + '-Rank-*.txt'),
             *(Path(modules[i] + '.olean') for i in sample)]
package([Path('.')], names, generated, work / 'ByteTreeRank-inputs.tgz')
PY
    ;;
  shard)
    id=$2; parts=$3; procs=$4; mem=$5
    tar xzf "$RUNNER_TEMP/ByteTreeRank-inputs.tgz"
    awk -v p="$id" -v n="$parts" '(NR-1)%n==p' "${ns}-Rank-checks.txt" > assigned.txt
    test -s assigned.txt
    while read -r m; do
      if [[ ! -s "$m.olean" ]]; then echo "$m"; fi
    done < assigned.txt > pending.txt
    MEM="$mem" xargs -r -P "$procs" -n 1 bash -c 'set -eu; lean -j1 -M "$MEM" -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < pending.txt
    sed 's/$/.olean/' assigned.txt > checked.txt
    tar czf "$RUNNER_TEMP/ByteTreeRank-${id}.tgz" -T checked.txt
    ;;
  audit)
    parts=$2
    tar xzf "$RUNNER_TEMP/ByteTreeRank-inputs.tgz"
    for ((i=0; i<parts; i++)); do
      tar xzf "$RUNNER_TEMP/all/tree-lower-Rank-${i}/ByteTreeRank-${i}.tgz"
    done
    for list in "${ns}-Rank"-join*.txt; do
      if [[ -s "$list" ]]; then
        xargs -r -P 3 -n 1 bash -c 'set -eu; lean -j1 -M 4800 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < "$list"
      fi
    done
    check "${ns}RankDone" 8000
    sha256sum "${ns}Rank"*.lean > ByteTreeRank-source.sha256
    tar czf "$RUNNER_TEMP/verified-ByteTreeRank.tgz" -- "${ns}Rank"*.olean "${ns}RankDone.lean" "${ns}RankOracle.lean" "${ns}RankTest.lean" ByteTreeRank-source.sha256
    ;;
  *)
    echo "Unknown op: $op" >&2
    exit 2
    ;;
esac
