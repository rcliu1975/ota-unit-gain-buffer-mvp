#!/usr/bin/env bash

set -euo pipefail

if ! command -v apt-get >/dev/null 2>&1; then
  echo "apt-get not found; this script targets Ubuntu/Debian systems." >&2
  exit 1
fi

if [ "${EUID:-$(id -u)}" -eq 0 ]; then
  apt-get update
  DEBIAN_FRONTEND=noninteractive apt-get install -y gtkwave
else
  sudo apt-get update
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y gtkwave
fi

gtkwave --version | head -n 1
