#!/usr/bin/env bash
# q07 — Record the etcd version and take a snapshot · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 root 로 실행, 여러 번 실행해도 안전)
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "root 로 실행하세요 (sudo -i)"; exit 1; }
course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
course_dir /opt/course/7
command -v etcdctl >/dev/null && echo "etcdctl 있음" || echo "노드에 etcdctl 없음 — 풀이의 컨테이너 방법을 쓴다"
