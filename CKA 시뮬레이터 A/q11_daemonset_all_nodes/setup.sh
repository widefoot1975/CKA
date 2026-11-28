#!/usr/bin/env bash
# q11 — DaemonSet that also runs on control plane nodes · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-tiger
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete daemonset ds-important --ignore-not-found --wait=true

# 시작 상태 확인: 노드별 taint
kubectl get nodes -o custom-columns=NAME:.metadata.name,TAINTS:.spec.taints[*].key
