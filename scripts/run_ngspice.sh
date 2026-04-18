#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

target="${1:-}"

if ! command -v ngspice >/dev/null 2>&1; then
  echo "ngspice not found in PATH" >&2
  exit 127
fi

case "$target" in
  smoke)
    netlist="netlists/smoke_voltage_follower.cir"
    logfile="results/smoke_voltage_follower.log"
    ;;
  ota_core)
    netlist="netlists/ota_core.cir"
    logfile="results/ota_core.log"
    ;;
  ota_buffer)
    netlist="netlists/ota_buffer_tb.cir"
    logfile="results/ota_buffer_tb.log"
    ;;
  *)
    echo "usage: scripts/run_ngspice.sh <smoke|ota_core|ota_buffer>" >&2
    exit 2
    ;;
esac

mkdir -p results
echo "Running $netlist"
ngspice -b -o "$logfile" "$netlist"
echo "Log written to $logfile"
