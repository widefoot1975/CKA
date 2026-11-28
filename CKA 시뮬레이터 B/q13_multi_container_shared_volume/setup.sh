#!/usr/bin/env bash
# q13 — Three containers sharing an emptyDir volume · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod multi-container-playground --ignore-not-found --wait=true
kubectl get pod
