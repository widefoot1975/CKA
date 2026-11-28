#!/usr/bin/env bash
# q12 — Pin a pod to control plane nodes without new labels · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod pod1 --ignore-not-found
