#!/usr/bin/env bash
# q07 — Scripts that report node and pod resource usage · 사전 환경 설정
# 실행: bash setup.sh   (k8s-c1 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
D=/opt/course/7
course_dir "$D"

# 시작 상태 확인: kubectl top 이 동작해야 한다
if kubectl top node >/dev/null 2>&1; then
  echo "metrics-server 응답 확인"
else
  echo "주의: kubectl top 이 실패합니다. metrics-server 를 먼저 설치하세요"
fi
