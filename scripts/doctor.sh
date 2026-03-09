#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEST_NVIM="${ROOT_DIR}/scripts/test-config.sh"

if [[ ! -x "${TEST_NVIM}" ]]; then
  echo "missing executable: ${TEST_NVIM}" >&2
  exit 1
fi

echo "== Dependency checks =="
required_bins=(git rg fd go gopls ruby ruby-lsp node npm)
missing=()
for bin in "${required_bins[@]}"; do
  if ! command -v "${bin}" >/dev/null 2>&1; then
    missing+=("${bin}")
  fi
done

if [[ ${#missing[@]} -gt 0 ]]; then
  echo "missing executables: ${missing[*]}"
else
  echo "all required executables found"
fi

echo
echo "== Neovim headless health =="
"${TEST_NVIM}" --headless '+checkhealth' '+qall' || true

if [[ ${#missing[@]} -gt 0 ]]; then
  exit 1
fi
