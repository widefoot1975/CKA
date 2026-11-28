#!/usr/bin/env bash
# q02 — Static pod on the control plane exposed through a NodePort · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
rm -f /etc/kubernetes/manifests/my-static-pod.yaml
kubectl delete svc static-pod-service --ignore-not-found
kubectl get pod -o wide
