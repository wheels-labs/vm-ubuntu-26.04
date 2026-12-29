#!/bin/bash
# Adds what every VM of wheels has to Ubuntu's official cloud image.
set -euo pipefail

# The packages as Ubuntu had them at this moment, so that the recipe always gives the same.
snapshot=20261229T000000Z

export DEBIAN_FRONTEND=noninteractive
systemctl stop apt-daily.timer apt-daily-upgrade.timer apt-daily.service apt-daily-upgrade.service
apt-get update --snapshot "$snapshot"
# Every package as it was at the snapshot, so a new VM has no updates waiting.
apt-get upgrade --snapshot "$snapshot" -y
apt-get install --snapshot "$snapshot" -y --no-install-recommends qemu-guest-agent

# Lists of packages are out of date soon, and a VM gets its own.
apt-get clean
rm -rf /var/lib/apt/lists/*
