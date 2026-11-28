#!/usr/bin/env bash
# q01 — Fill a ConfigMap with correct cluster DNS names · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

for ns in lima-control lima-workload; do kubectl delete ns $ns --ignore-not-found; done
