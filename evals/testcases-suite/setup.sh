#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p docs/adlc/2026-12-01-kasir
cp "$here/fixture/"*.md docs/adlc/2026-12-01-kasir/
