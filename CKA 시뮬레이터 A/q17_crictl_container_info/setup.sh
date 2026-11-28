#!/usr/bin/env bash
# q17 — Inspect a pod's container on the node with crictl · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
NS=project-tiger
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete pod tigers-reunite --ignore-not-found --wait=true
D=/opt/course/17
course_dir "$D"

# 시작 상태 확인
kubectl -n $NS get pod
ls -ld "$D"
