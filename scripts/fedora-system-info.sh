#!/usr/bin/env bash
set -euo pipefail

# Read-only helper: displays basic system information.
# It does not install packages or modify system settings.

echo "=== Operating system ==="
if [[ -r /etc/os-release ]]; then
  . /etc/os-release
  printf '%s %s\\n' "${NAME:-Unknown}" "${VERSION:-}"
else
  echo "Could not read /etc/os-release"
fi

echo
echo "=== Kernel ==="
uname -r

echo
echo "=== Architecture ==="
uname -m

echo
echo "=== Desktop session ==="
printf 'Desktop: %s\\n' "${XDG_CURRENT_DESKTOP:-Unknown}"
printf 'Session: %s\\n' "${XDG_SESSION_TYPE:-Unknown}"
