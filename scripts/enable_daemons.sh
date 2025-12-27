#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 1 ]]; then
  echo "usage: $0 rip|eigrp|ospf|bgp ..."
  exit 2
fi
file="/etc/frr/daemons"
tmp="$(mktemp)"
cp -f "$file" "$tmp"
for d in "$@"; do
  case "$d" in
    rip)  sed -i 's/^ripd=.*/ripd=yes/' "$tmp" ;;
    eigrp) sed -i 's/^eigrpd=.*/eigrpd=yes/' "$tmp" ;;
    ospf) sed -i 's/^ospfd=.*/ospfd=yes/' "$tmp" ;;
    bgp)  sed -i 's/^bgpd=.*/bgpd=yes/' "$tmp" ;;
    *) echo "unknown daemon: $d" ; exit 3 ;;
  esac
done
cp -f "$tmp" "$file"
rm -f "$tmp"
systemctl restart frr
