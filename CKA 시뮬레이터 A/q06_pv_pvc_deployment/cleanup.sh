#!/usr/bin/env bash
# q06 — Static PV, matching PVC and a Deployment that mounts it · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-t230 --ignore-not-found --wait=true
kubectl delete pv safari-pv --ignore-not-found
