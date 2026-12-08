#!/usr/bin/env bash
# Installs apt packages on a hosted Ubuntu runner.
#
# Usage: ci_apt_install.sh <package>...
#
# The runner's regional mirrors (Azure, EC2) sometimes stall for many minutes
# without failing over (actions/runner-images#14594, #14823, #15494), so this
# uses Ubuntu's main archive instead.
set -euo pipefail

list=/etc/apt/apt-mirrors.txt
if [ -f "$list" ]; then
  sudo sed -i -E '/(azure|ec2)\.archive\.ubuntu\.com/d' "$list"
  grep -q '//archive\.ubuntu\.com' "$list" ||
    printf 'http://archive.ubuntu.com/ubuntu/\tpriority:1\n' |
    sudo tee -a "$list" >/dev/null
  cat "$list"
fi

opts=(-o Acquire::Retries=3 -o Acquire::http::Timeout=20)
sudo apt-get "${opts[@]}" update -y
sudo apt-get "${opts[@]}" install -y "$@"
