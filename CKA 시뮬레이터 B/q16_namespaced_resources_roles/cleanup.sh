#!/usr/bin/env bash
# q16 — List namespaced resource types and find the busiest namespace · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

for ns in project-orion project-lyra project-vega project-draco; do kubectl delete ns $ns --ignore-not-found; done
rm -rf /opt/course/16
