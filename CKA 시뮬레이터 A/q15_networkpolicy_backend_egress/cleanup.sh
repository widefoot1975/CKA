#!/usr/bin/env bash
# q15 — Restrict a backend to two database ports with an egress policy · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-snake --ignore-not-found
