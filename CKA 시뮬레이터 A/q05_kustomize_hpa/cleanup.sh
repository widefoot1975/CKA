#!/usr/bin/env bash
# q05 — Replace a custom autoscaler with an HPA in Kustomize overlays · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

for ns in api-gateway-staging api-gateway-prod; do kubectl delete ns $ns --ignore-not-found; done
D=/opt/course/5
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
