#!/usr/bin/env bash
# q17 — Inspect a pod's container on the node with crictl · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl -n project-tiger delete pod tigers-reunite --ignore-not-found
D=/opt/course/17
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
