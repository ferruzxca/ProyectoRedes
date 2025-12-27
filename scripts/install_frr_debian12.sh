#!/usr/bin/env bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y curl gnupg lsb-release ca-certificates
install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.frrouting.org/frr/keys.asc | gpg --dearmor -o /etc/apt/keyrings/frr.gpg
codename="$(lsb_release -sc)"
echo "deb [signed-by=/etc/apt/keyrings/frr.gpg] https://deb.frrouting.org/frr ${codename} frr-stable" > /etc/apt/sources.list.d/frr.list
apt-get update -y
apt-get install -y frr frr-pythontools
systemctl enable --now frr
vtysh -c "show version" >/dev/null
