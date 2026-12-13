#!/usr/bin/env bash

set -euo pipefail

echo "Validating labels..." >&2

cd "$(dirname "${BASH_SOURCE[0]}")/../prow/config"
expected=$(mktemp)
trap 'rm -f "$expected"' EXIT

# Generate expected labels.
go run k8s.io/test-infra/label_sync@v0.0.0-20261212165217-5973d7b80535 \
  --config=labels.yaml \
  --action=docs \
  --docs-template=labels.md.tmpl \
  --docs-output="$expected"

if ! diff -u labels.md "$expected"; then
  echo "ERROR: labels.md out of date. Fix with scripts/update-labels.sh" >&2
  exit 1
fi
