#!/usr/bin/env bash
# q12 — Deployment that places at most one pod per worker node · 사전 환경 설정
# 실행: bash setup.sh   (k8s-c1 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-tiger
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete deployment deploy-important --ignore-not-found --wait=true

# 시작 상태 확인: 스케줄 가능한 워커 수 (컨트롤 플레인·cordon 노드 제외)
W=$(kubectl get nodes -l '!node-role.kubernetes.io/control-plane' --no-headers | grep -vc SchedulingDisabled || true)
echo "스케줄 가능한 워커: $W 대 → 레플리카는 $((W + 1)) 개로"
