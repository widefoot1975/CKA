#!/usr/bin/env bash
# q09 — Stop the scheduler and place a pod by hand · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
M=/etc/kubernetes/manifests
if [ ! -f $M/kube-scheduler.yaml ] && [ -f /etc/kubernetes/kube-scheduler.yaml ]; then
  mv /etc/kubernetes/kube-scheduler.yaml $M/
fi
kubectl delete pod manual-schedule manual-schedule2 --ignore-not-found
