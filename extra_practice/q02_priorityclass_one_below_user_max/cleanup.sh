#!/usr/bin/env bash
# x02 — 실습 후 정리
# 실행: bash cleanup.sh
set -euo pipefail

kubectl delete ns prio --ignore-not-found
kubectl delete priorityclass high-priority user-batch user-critical --ignore-not-found
