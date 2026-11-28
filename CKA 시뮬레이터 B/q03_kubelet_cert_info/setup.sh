#!/usr/bin/env bash
# q03 — Read issuer and key usage of the kubelet certificates · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
course_dir /opt/course/3
ssh -o BatchMode=yes node01 ls /var/lib/kubelet/pki/ || echo "주의: ssh node01 이 되지 않습니다"
