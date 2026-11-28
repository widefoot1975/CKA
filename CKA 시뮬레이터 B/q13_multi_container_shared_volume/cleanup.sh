#!/usr/bin/env bash
# q13 — Three containers sharing an emptyDir volume · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod multi-container-playground --ignore-not-found
