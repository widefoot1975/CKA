#!/usr/bin/env bash
# p3 — Move new Services to a different Service CIDR · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
BK=/root/sa-p3-backup
M=/etc/kubernetes/manifests
if [ ! -d "$BK" ]; then
  mkdir -p "$BK"
  cp -a $M/kube-apiserver.yaml $M/kube-controller-manager.yaml "$BK/"
fi
kubectl -n default delete svc check-ip-service check-ip-service2 --ignore-not-found
kubectl -n default delete pod check-ip --ignore-not-found --wait=true

# 시작 상태 확인: 지금의 Service CIDR
grep -h -- '--service-cluster-ip-range' $M/kube-apiserver.yaml $M/kube-controller-manager.yaml
kubectl get servicecidr 2>/dev/null || echo "(ServiceCIDR API 없음 — 1.33 이전 버전)"
