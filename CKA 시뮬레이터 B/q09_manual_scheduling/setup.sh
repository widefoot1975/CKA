#!/usr/bin/env bash
# q09 — Stop the scheduler and place a pod by hand · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
M=/etc/kubernetes/manifests
if [ ! -f $M/kube-scheduler.yaml ] && [ -f /etc/kubernetes/kube-scheduler.yaml ]; then
  mv /etc/kubernetes/kube-scheduler.yaml $M/
fi
kubectl delete pod manual-schedule manual-schedule2 --ignore-not-found --wait=true

# 시작 상태 확인: scheduler Running
sleep 5
kubectl -n kube-system get pod | grep scheduler || echo "scheduler 가 아직 뜨지 않았습니다. 잠시 뒤 다시 확인하세요"
