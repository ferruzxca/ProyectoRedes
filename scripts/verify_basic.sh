#!/usr/bin/env bash
set -euo pipefail
targets=("4.0.0.10" "10.0.0.10")
for t in "${targets[@]}"; do
  ping -c2 -W2 "$t" || true
  traceroute -n -w2 -q1 "$t" || true
done
