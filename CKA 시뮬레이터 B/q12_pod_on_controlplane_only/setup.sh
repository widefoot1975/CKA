#!/usr/bin/env bash
# q12 — Pin a pod to control plane nodes without new labels · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod pod1 --ignore-not-found --wait=true
kubectl get nodes --show-labels | tr ',' '\n' | grep -E '^NAME|node-role' || true
kubectl get nodes -o custom-columns=NAME:.metadata.name,TAINTS:.spec.taints[*].key
