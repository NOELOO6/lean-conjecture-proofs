#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
label=$1
helpers="$GITHUB_WORKSPACE/Research/prime_gaps_concatenation/kernel"
historical="$GITHUB_WORKSPACE/history"
case "$label" in
  window|billion|ten-billion|hundred-billion|shared-pilot)
    project="$historical/Research/prime_gaps_concatenation"
    cd "$historical"
    case "$label" in
      window) script=universal;root=FiveRoots ;;
      billion) script=billion;root=Flat9Result ;;
      ten-billion) script=ten-billion;root=Flat10JoinResult ;;
      hundred-billion) script=hundred-billion;root=Dag11End ;;
      shared-pilot) script=shared-lower;root=SharedLower5Count ;;
    esac
    build="$RUNNER_TEMP/checked";mkdir -p "$build"
    # Preserve the exact published compile commands, and retain their output for the join.
    python3 - "$project/replay-$script.sh" "$project/run-export.sh" "$build" <<'PY'
from pathlib import Path
import sys,shlex
src,out=map(Path,sys.argv[1:3])
text=src.read_text()
before='build_dir=$(mktemp -d)\ntrap \'rm -rf -- "$build_dir"\' EXIT'
assert text.count(before)==1
out.write_text(text.replace(before,'build_dir='+shlex.quote(sys.argv[3])))
PY
    bash "$project/run-export.sh"
    ;;
  trillion|ten-trillion|parity)
    cd "$historical"
    build="$historical/Research/prime_gaps_concatenation/kernel"
    case "$label" in
      trillion) bash "$build/shared_dag_stage.sh" audit 6;root=Transfer12End ;;
      ten-trillion) bash "$build/repair_decimal_stage.sh" 13 12;root=CertifiedDecimal13 ;;
      parity) bash "$build/finish_parity_stage.sh";root=FifteenthDecadeParity ;;
    esac
    ;;
  *) exit 2 ;;
esac
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
lean -j1 -M 6200 --run "$helpers/ListSieveImports.lean" "$build" "$root" > "$RUNNER_TEMP/$label.names"
python3 "$helpers/package_root_prerequisite.py" "$build" "$RUNNER_TEMP/$label.names" "$RUNNER_TEMP/$label.tgz"
