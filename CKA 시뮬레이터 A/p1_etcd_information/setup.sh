#!/usr/bin/env bash
# p1 — Collect etcd TLS settings from its static pod · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
D=/opt/course/p1
rm -rf "$D"; mkdir -p "$D"
ls /etc/kubernetes/manifests/etcd.yaml
