#!/usr/bin/env bash
# Upstream's own test suite (jest, no Valkey or Firebase needed), as in its .github/workflows/test.yml.
set -euo pipefail
cd "$1/functions"
npm ci
TZ=UTC npm test  # the rate-limiter date tests assume UTC
