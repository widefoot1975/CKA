#!/usr/bin/env bash
# q12 — Deployment that places at most one pod per worker node · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-tiger
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete deployment deploy-important --ignore-not-found --wait=true

# 시작 상태 확인: Pod 를 받을 수 있는 노드 수 (NoSchedule taint 나 cordon 이 없는 노드)
N=$(kubectl get nodes -o go-template='{{range .items}}{{$ok := not .spec.unschedulable}}{{range .spec.taints}}{{if eq .effect "NoSchedule"}}{{$ok = false}}{{end}}{{end}}{{if $ok}}{{.metadata.name}}{{"
"}}{{end}}{{end}}' | grep -c . || true)
kubectl get nodes -o custom-columns=NAME:.metadata.name,TAINTS:.spec.taints[*].effect
echo "Pod 를 받을 수 있는 노드: $N 대 → 레플리카는 $((N + 1)) 개로"
