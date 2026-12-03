#!/usr/bin/env bash
set -eu
cd "$RUNNER_TEMP"
{
 date -u
 free -h
 for p in $(pgrep -x lean || true); do
   ps -p "$p" -o pid,wchan:24,etime,time,rss,vsz,maj_flt,min_flt,pcpu || true
   grep -E '^Vm(Swap|RSS):|^Rss' "/proc/$p/status" || true
   grep -E '^(read|write)_bytes:' "/proc/$p/io" || true
   wc -l "/proc/$p/maps" || true
 done
 grep -E 'Checking |depends on axioms|KiB RSS|error:|distinct' roots.log | tail -12 || true
} >> roots-progress.txt
