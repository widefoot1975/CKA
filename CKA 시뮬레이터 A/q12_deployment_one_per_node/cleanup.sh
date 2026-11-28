#!/usr/bin/env bash
# q12 — Deployment that places at most one pod per worker node · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl -n project-tiger delete deployment deploy-important --ignore-not-found
