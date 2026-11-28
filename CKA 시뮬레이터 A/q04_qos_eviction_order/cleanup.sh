#!/usr/bin/env bash
# q04 — Identify the pods evicted first under resource pressure · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-c13 --ignore-not-found
D=/opt/course/4
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
