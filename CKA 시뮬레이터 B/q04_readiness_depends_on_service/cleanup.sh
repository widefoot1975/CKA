#!/usr/bin/env bash
# q04 — Readiness probe that waits for another Service · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod ready-if-service-ready am-i-ready --ignore-not-found
kubectl delete svc service-am-i-ready --ignore-not-found
