#!/usr/bin/env bash
set -euo pipefail

: "${REPO_URL:?Set REPO_URL=https://github.com/<org>/<repo>.git first}"
: "${GRAFANA_ADMIN_PASSWORD:?Set GRAFANA_ADMIN_PASSWORD first}"
[[ -f k8s/base/11-secret.yaml ]] || { echo "Create k8s/base/11-secret.yaml from 11-secret.example.yaml first."; exit 1; }

./scripts/01-install-docker.sh
./scripts/02-install-k3s.sh
./scripts/03-install-argocd.sh
./scripts/04-install-monitoring.sh
./scripts/05-bootstrap-devconnect.sh
