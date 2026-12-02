#!/usr/bin/env bash
# Build ByteRank14P52480W64 (exact O(1) prime count through 100,761,598) and verify all 1,800,836 P16 cubic deletions.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
stem="ByteRank14P52480W64"
cap=100761598
ns="SharedLower16"

check() {
  local m=$1
  local mem=${2:-6200}
  echo "Checking $m"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
}

case "$op" in
  oracle-prepare)
    tar xzf "$RUNNER_TEMP/inputs.tgz"
    python3 kernel_order.py WheelByteRanks > byte-deps.txt
    : > new-deps.txt
    while read -r m; do
      if [[ ! -s "$m.olean" ]]; then check "$m" 6200; echo "$m.olean" >> new-deps.txt; fi
    done < byte-deps.txt
    python3 render_fast_byte_ranks.py . 14 52480 64 256
    xargs -r -P 4 -n 1 bash -c 'set -eu; lean -j1 -M 3200 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < "${stem}-data.txt"
    check "${stem}Table" 6200
    # Smoke-test first and last proof modules before sharding
    check "$(head -n 1 "${stem}-proofs.txt")" 6200
    check "$(tail -n 1 "${stem}-proofs.txt")" 6200
    tar czf "$RUNNER_TEMP/byte-oracle-table.tgz" -T new-deps.txt -- WheelByteRanks.olean "${stem}"Data*.olean "${stem}Table.olean" "${stem}Table.lean" "${stem}"Data*.lean "${stem}"-*.txt
    tar czf "$RUNNER_TEMP/byte-oracle-proof-sources.tgz" -- "${stem}"Proof*.lean "${stem}End.lean"
    ;;
  oracle-shard)
    id=$2; parts=$3
    tar xzf "$RUNNER_TEMP/inputs.tgz"
    tar xzf "$RUNNER_TEMP/table/byte-oracle-table.tgz"
    tar xzf "$RUNNER_TEMP/sources/byte-oracle-proof-sources.tgz"
    awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' "${stem}-proofs.txt" > assigned.txt
    test -s assigned.txt
    xargs -r -P 2 -n 1 bash -c 'set -eu; echo "$1"; lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < assigned.txt
    sed 's/$/.olean/' assigned.txt > checked.txt
    tar czf "$RUNNER_TEMP/oracle-proof-${id}.tgz" -T checked.txt
    ;;
  oracle-audit)
    parts=$2
    tar xzf "$RUNNER_TEMP/inputs.tgz"
    tar xzf "$RUNNER_TEMP/table/byte-oracle-table.tgz"
    tar xzf "$RUNNER_TEMP/sources/byte-oracle-proof-sources.tgz"
    for ((i=0; i<parts; i++)); do
      tar xzf "$RUNNER_TEMP/all/byte-oracle-proof-${i}/oracle-proof-${i}.tgz"
    done
    check "${stem}End" 11500
    sha256sum "${stem}"*.lean > "${stem}.sha256"
    tar czf "$RUNNER_TEMP/byte-oracle-verified.tgz" -- "${stem}"Proof*.olean "${stem}End.olean" "${stem}End.lean" "${stem}.sha256"
    ;;
  rank-gate)
    # Prepare fast SharedLower16Rank inputs WITHOUT Word14Table (only ~30 MB ByteRank14P52480W64Table!)
    for f in inputs high-inputs-16 fast-16; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
    tar xzf "$RUNNER_TEMP/table/byte-oracle-table.tgz"
    tar xzf "$RUNNER_TEMP/lower-math/lower-math-data.tgz"
    # Overwrite SharedLower16RankOracle & SharedLower16RankTest to use ByteRank14P52480W64Table directly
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
    check "${ns}RankOracle" 4000
    check "${ns}RankTest" 4000
    lean -j1 -M 6000 --run ListSieveImports.lean . "${ns}RankTest" > "$RUNNER_TEMP/Rank-modules.txt"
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
    p = subprocess.run(['/usr/bin/time', '-f', 'MAXRSS=%M', 'lean', '-j1', '-M', '3600', '-s', '65536', '-o', m + '.olean', m + '.lean'],
                       capture_output=True, text=True)
    dt = time.monotonic() - t0
    if p.returncode != 0:
        print(p.stdout, p.stderr, flush=True)
        raise SystemExit(p.returncode)
    for line in (p.stderr + '\n' + p.stdout).splitlines():
        if line.startswith('MAXRSS='):
            max_kb = max(max_kb, int(line.split('=')[1]))
    times.append(dt)
    print(f'{m} checked in {dt:.3f}s (max_kb={max_kb})', flush=True)
# Choose concurrency P based on measured RSS on 16 GiB / 4 vCPU runner
if max_kb <= 2600000:
    procs, mem = 4, 3400
elif max_kb <= 4200000:
    procs, mem = 3, 4600
else:
    procs, mem = 2, 6200
remaining = len(modules) - len(sample)
per_mod = max(max(times) * 0.75, statistics.median(times)) * 1.4 / procs
# Target ~40 min per shard so total completes quickly with high parallelism
parts = min(48, max(4, math.ceil(remaining * per_mod / (40 * 60))))
plan = {
    'family': 'FastRank', 'modules': len(modules), 'procs': procs, 'mem_mb': mem,
    'max_rss_kb': max_kb,
    'samples': dict(zip([modules[i] for i in sample], times)),
    'shards': parts,
}
(work / 'FastRank-plan.json').write_text(json.dumps(plan, indent=2) + '\n')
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
package([Path('.')], names, generated, work / 'FastRank-inputs.tgz')
PY
    ;;
  rank-shard)
    id=$2; parts=$3; procs=$4; mem=$5
    tar xzf "$RUNNER_TEMP/FastRank-inputs.tgz"
    awk -v p="$id" -v n="$parts" '(NR-1)%n==p' "${ns}-Rank-checks.txt" > assigned.txt
    test -s assigned.txt
    while read -r m; do
      if [[ ! -s "$m.olean" ]]; then echo "$m"; fi
    done < assigned.txt > pending.txt
    MEM="$mem" xargs -r -P "$procs" -n 1 bash -c 'set -eu; lean -j1 -M "$MEM" -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < pending.txt
    sed 's/$/.olean/' assigned.txt > checked.txt
    tar czf "$RUNNER_TEMP/FastRank-${id}.tgz" -T checked.txt
    ;;
  rank-audit)
    parts=$2
    tar xzf "$RUNNER_TEMP/FastRank-inputs.tgz"
    for ((i=0; i<parts; i++)); do
      tar xzf "$RUNNER_TEMP/all/fast-lower-Rank-${i}/FastRank-${i}.tgz"
    done
    for list in "${ns}-Rank"-join*.txt; do
      if [[ -s "$list" ]]; then
        xargs -r -P 4 -n 1 bash -c 'set -eu; lean -j1 -M 3400 -s 65536 -o "$1.olean" "$1.lean" || exit 255' _ < "$list"
      fi
    done
    check "${ns}RankDone" 6200
    sha256sum "${ns}Rank"*.lean > FastRank-source.sha256
    tar czf "$RUNNER_TEMP/verified-FastRank.tgz" -- "${ns}Rank"*.olean "${ns}RankDone.lean" "${ns}RankOracle.lean" "${ns}RankTest.lean" FastRank-source.sha256
    ;;
  *)
    echo "Unknown op: $op" >&2
    exit 2
    ;;
esac
