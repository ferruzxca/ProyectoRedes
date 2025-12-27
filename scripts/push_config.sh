#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
  echo "usage: $0 R7"
  exit 2
fi
router="$1"
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/configs/frr/${router}/frr.conf"
if [[ ! -f "$src" ]]; then
  echo "missing: $src"
  exit 3
fi
install -m 0640 -o frr -g frr "$src" /etc/frr/frr.conf
systemctl restart frr
vtysh -c "show running-config" >/dev/null
