#!/usr/bin/env bash
# q16 — Back up CoreDNS config and add a second cluster domain · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

ORIG=$HOME/.sa16-Corefile
if [ -f "$ORIG" ]; then
  kubectl -n kube-system create configmap coredns --from-file=Corefile="$ORIG" --dry-run=client -o yaml | kubectl apply -f -
  kubectl -n kube-system rollout restart deploy coredns
  kubectl -n kube-system rollout status deploy coredns --timeout=120s
  rm -f "$ORIG"
fi
kubectl delete pod bb --ignore-not-found
D=/opt/course/16
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
