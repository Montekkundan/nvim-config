#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEST_ROOT="${ROOT_DIR}/.nvim-test"
CONFIG_HOME="${TEST_ROOT}/config"
DATA_HOME="${TEST_ROOT}/data"
STATE_HOME="${TEST_ROOT}/state"
CACHE_HOME="${TEST_ROOT}/cache"

mkdir -p "${CONFIG_HOME}" "${DATA_HOME}" "${STATE_HOME}" "${CACHE_HOME}"
ln -sfn "${ROOT_DIR}" "${CONFIG_HOME}/nvim"

export XDG_CONFIG_HOME="${CONFIG_HOME}"
export XDG_DATA_HOME="${DATA_HOME}"
export XDG_STATE_HOME="${STATE_HOME}"
export XDG_CACHE_HOME="${CACHE_HOME}"

exec nvim "$@"
