#!/usr/bin/env bash
set -euo pipefail

SERVICE_PATTERN="${SERVICE_PATTERN:-node}"
RPC_HOST="${RPC_HOST:-127.0.0.1}"
RPC_PORT="${RPC_PORT:-8545}"

if [[ ! "$RPC_HOST" =~ ^[A-Za-z0-9._:-]+$ ]]; then
  echo "RPC_HOST contains unsupported characters." >&2
  exit 2
fi
if [[ ! "$RPC_PORT" =~ ^[0-9]{1,5}$ ]] || (( 10#$RPC_PORT < 1 || 10#$RPC_PORT > 65535 )); then
  echo "RPC_PORT must be an integer from 1 to 65535." >&2
  exit 2
fi

section() { printf '\n== %s ==\n' "$1"; }

section "System"
uname -a
printf 'Uptime: '; uptime -p 2>/dev/null || uptime
printf 'Load: '; cat /proc/loadavg

section "Memory"
free -h

section "Disk"
df -hT / | sed -n '1,2p'

section "Docker"
if command -v docker >/dev/null 2>&1; then
  docker --version
  docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}' || true
else
  echo "docker: not installed"
fi

section "Matching systemd services"
if command -v systemctl >/dev/null 2>&1; then
  systemctl --no-pager --type=service --state=running 2>/dev/null | grep -iF -- "$SERVICE_PATTERN" || echo "No running service matched: $SERVICE_PATTERN"
else
  echo "systemctl: unavailable"
fi

section "RPC reachability"
if timeout 3 bash -c '</dev/tcp/"$1"/"$2"' _ "$RPC_HOST" "$RPC_PORT" 2>/dev/null; then
  echo "reachable: ${RPC_HOST}:${RPC_PORT}"
else
  echo "unreachable: ${RPC_HOST}:${RPC_PORT}"
fi
