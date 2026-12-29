#!/bin/bash
# Adds what every VM of wheels has to Ubuntu's official cloud image.
set -euo pipefail

# The packages as Ubuntu had them at this moment, so that the recipe always gives the same.
snapshot=20261229T000000Z

# Oh My Bash, at a commit of 2026-10-28.
omb=94c2977eda06f230aafa9628fcd869123f01896b
omb_sha256=2d50a7eb5573d3611e9fe46e4c56b27e230cb6941c8fe88f695d71bfefaffff9

# What people reach for first in a VM.
tools=(
  jq unzip zip tree file nano bash-completion
  dnsutils iputils-ping traceroute mtr-tiny netcat-openbsd socat tcpdump iperf3
  htop lsof strace sysstat
)

export DEBIAN_FRONTEND=noninteractive
systemctl stop apt-daily.timer apt-daily-upgrade.timer apt-daily.service apt-daily-upgrade.service
apt-get update --snapshot "$snapshot"
# Every package as it was at the snapshot, so a new VM has no updates waiting. A new kernel is a new package.
apt-get upgrade --snapshot "$snapshot" -y --with-new-pkgs
apt-get install --snapshot "$snapshot" -y --no-install-recommends qemu-guest-agent "${tools[@]}"
# iostat works without its regular collecting, which would write to every VM's disk.
systemctl disable --now sysstat.service sysstat-collect.timer sysstat-rotate.timer sysstat-summary.timer

# A VM makes its user on its first start, with a copy of /etc/skel. root keeps a plain bash.
skel=/etc/skel
archive=$(mktemp)
trap 'rm -f "$archive"' EXIT
curl -fsSL --retry 3 -o "$archive" "https://github.com/ohmybash/oh-my-bash/archive/$omb.tar.gz"
echo "$omb_sha256  $archive" | sha256sum --check --quiet
mkdir "$skel/.oh-my-bash"
tar -xzf "$archive" --no-same-owner --strip-components=1 -C "$skel/.oh-my-bash"
# Its own settings go below Ubuntu's, without the check for updates: a new version comes with a new image.
{
  printf '\n# Oh My Bash\n'
  sed 's/^# DISABLE_AUTO_UPDATE="true"$/DISABLE_AUTO_UPDATE="true"/' "$skel/.oh-my-bash/templates/bashrc.osh-template"
} >>"$skel/.bashrc"
grep -qx 'DISABLE_AUTO_UPDATE="true"' "$skel/.bashrc"

# Each one is there.
for tool in jq unzip zip tree file nano dig ping traceroute mtr nc socat tcpdump iperf3 htop lsof strace iostat; do
  command -v "$tool"
done

# Lists of packages are out of date soon, and a VM gets its own.
apt-get clean
rm -rf /var/lib/apt/lists/*
