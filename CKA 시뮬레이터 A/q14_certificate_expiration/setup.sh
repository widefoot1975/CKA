#!/usr/bin/env bash
# q14 — Check API server certificate expiry and prepare its renewal · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
D=/opt/course/14
rm -rf "$D"; mkdir -p "$D"

# 시작 상태 확인
ls -l /etc/kubernetes/pki/apiserver.crt
ls -ld "$D"
