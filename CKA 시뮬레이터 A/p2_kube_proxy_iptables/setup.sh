#!/usr/bin/env bash
# p2 — Trace the iptables rules kube-proxy creates for a Service · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
NS=project-hamster
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete svc p2-service --ignore-not-found
kubectl -n $NS delete pod p2-pod --ignore-not-found --wait=true
D=/opt/course/p2
rm -rf "$D"; mkdir -p "$D"

# 시작 상태 확인: kube-proxy 모드 (빈 값이면 iptables 기본값)
kubectl -n kube-system get cm kube-proxy -o jsonpath='{.data.config\.conf}' | grep -E '^mode:' || true
