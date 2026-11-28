#!/usr/bin/env bash
# q10 — ServiceAccount allowed only to create Secrets and ConfigMaps · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-hamster
kubectl -n $NS delete rolebinding processor --ignore-not-found
kubectl -n $NS delete role processor --ignore-not-found
kubectl -n $NS delete serviceaccount processor --ignore-not-found
