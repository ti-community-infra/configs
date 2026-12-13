#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/../prow/config"

# Generate labels.
go run k8s.io/test-infra/label_sync@v0.0.0-20261212165217-5973d7b80535 \
  --config=labels.yaml \
  --action=docs \
  --docs-template=labels.md.tmpl \
  --docs-output=labels.md
