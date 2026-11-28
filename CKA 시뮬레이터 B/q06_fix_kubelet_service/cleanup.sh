#!/usr/bin/env bash
# q06 — Bring a stopped kubelet back on the control plane · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
BK=/root/sb06-backup
if [ -d "$BK" ]; then
  cp -a "$BK/unit" "$(cat "$BK/path")"
  rm -rf "$BK"
fi
systemctl daemon-reload
systemctl enable --now kubelet
systemctl restart kubelet
kubectl delete pod success --ignore-not-found
