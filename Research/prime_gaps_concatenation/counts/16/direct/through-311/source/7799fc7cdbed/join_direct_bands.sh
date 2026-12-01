#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
for f in inputs sieve-inputs high-inputs-16 grid-certified fast-16; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
for f in "$RUNNER_TEMP"/earlier/direct-*.tgz "$RUNNER_TEMP"/later/direct-*/direct-*.tgz; do tar xzf "$f"; done
check() { lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss JoinLossBands; do check "$m"; done
python3 render_loss_band.py 16 12 32 40 48 52 56 60 64
check JoinedLoss16From12To64
tar czf "$RUNNER_TEMP/complete-direct-losses-12-64.tgz" -- JoinedLoss16From12To64.lean JoinedLoss16From12To64.olean Loss16DirectFrom*Total.lean
