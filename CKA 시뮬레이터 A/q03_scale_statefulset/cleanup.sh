#!/usr/bin/env bash
# q03 — Scale down the workload that owns two pods · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-h800 --ignore-not-found
