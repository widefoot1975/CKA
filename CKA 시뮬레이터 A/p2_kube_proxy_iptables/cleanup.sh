#!/usr/bin/env bash
# p2 — Trace the iptables rules kube-proxy creates for a Service · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
kubectl -n project-hamster delete svc p2-service --ignore-not-found
kubectl -n project-hamster delete pod p2-pod --ignore-not-found
rm -rf /opt/course/p2
