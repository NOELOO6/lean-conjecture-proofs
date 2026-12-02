#!/usr/bin/env bash
# Reconstruct the 14-digit prime count from the published source stages.
set -euo pipefail
ulimit -s 65536
proof=$(cd "$(dirname "$0")" && pwd)
repo=$(git -C "$proof" rev-parse --show-toplevel)
src="$proof/counts/14/endpoint"
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
export RUNNER_TEMP="$temp/checkpoints" GITHUB_WORKSPACE="$temp/build" TRACE_EXPONENT=14
mkdir -p "$RUNNER_TEMP" "$GITHUB_WORKSPACE"
cd "$GITHUB_WORKSPACE"
ln -s "$repo/.lake" .lake
for file in lakefile.toml lakefile.lean lean-toolchain lake-manifest.json; do
  if [[ -f "$repo/$file" ]]; then cp "$repo/$file" .; fi
done
kernel=Research/prime_gaps_concatenation/kernel
reset_kernel() {
  if [[ -d "$kernel" ]]; then rm -rf -- "$kernel"; fi
}
restore() {
  reset_kernel
  python3 "$proof/counts/$1/restore_sources.py" "$2" "$kernel"
}
unpack() {
  reset_kernel
  mkdir -p "$kernel"
  tar xzf "$src/$1.tgz" -C "$kernel"
}
middle() {
  restore high-ranks e8f3b21f604856bdf609fc7496baf01f07a202c1
  for op in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$op" "$1"; done
}
# Reproduce the exact certified prime tables and small partial sieve.
restore 15/semiprimes b716b50b1cca191ddb727d2babe0b8a4bb1bf61d
bash "$kernel/high_rank_stage.sh" prepare 15
for i in {0..2}; do bash "$kernel/high_rank_stage.sh" shard 15 "$i" 3; done
bash "$kernel/high_rank_stage.sh" join 15 3
restore 15/semiprimes e78066cacfefd1aca11bbec98869aa2ffe5c7fa8
bash "$kernel/high_pairs_stage.sh" 15 prepare 3
middle 13
restore high-ranks 24aa391cd95e62cb293cc1b6c00b9f76b0672169
for op in prepare levels rough freeze; do bash "$kernel/middle_sparse_stage.sh" "$op" 13; done
restore high-ranks a3156134cb194cd412034116bf16550719ba8358
bash "$kernel/grid_stage.sh" prepare
for i in {0..11}; do bash "$kernel/grid_stage.sh" shard "$i" 12; done
bash "$kernel/grid_stage.sh" audit 12
middle 14
unpack linked-generator
bash "$kernel/atlas_dag_prepare.sh"
unpack linked-audit
bash "$kernel/linked_dag_stage.sh" prepare
for i in {0..23}; do bash "$kernel/linked_dag_stage.sh" shard "$i" 24; done
# Recheck each join. Use the small published terminal files directly.
export LEAN_PATH="$GITHUB_WORKSPACE/$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
for i in {0..23}; do tar xzf "$RUNNER_TEMP/linked-$i-checked.tgz"; done
check() { lean -j1 -s 65536 -o "$1.olean" "$1.lean"; }
for wave in dag14-join*.txt; do
  if [[ -s "$wave" ]]; then
    while read -r module; do check "$module"; done < "$wave"
  fi
done
cmp Dag14Phi.lean "$src/Dag14Phi.lean"
cp "$src"/{PairGroups,Total14*,CertifiedDecimal14,EndpointResidue14}.lean .
sha256sum --quiet -c "$src/decimal14.sha256"
check Dag14Phi
check PairGroups
for group in Total14Group*.lean; do check "${group%.lean}"; done
check Total14Result
check CertifiedDecimal14
check EndpointResidue14
