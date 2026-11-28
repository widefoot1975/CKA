#!/usr/bin/env bash
# q04 — Identify the pods evicted first under resource pressure · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
NS=project-c13
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl create ns $NS

mk() {   # 이름 레플리카 [kubectl set resources 인자...]
  local n=$1 r=$2; shift 2
  kubectl -n $NS create deployment "$n" --image=nginx:1-alpine --replicas="$r"
  if [ $# -gt 0 ]; then kubectl -n $NS set resources deployment "$n" "$@"; fi
}
mk c13-api      2 --requests=cpu=20m,memory=32Mi --limits=cpu=100m,memory=128Mi
mk c13-web      2 --requests=cpu=20m,memory=32Mi --limits=cpu=20m,memory=32Mi
mk c13-worker   2
mk c13-cache    1 --requests=memory=32Mi
mk c13-reporter 1

for d in c13-api c13-web c13-worker c13-cache c13-reporter; do
  kubectl -n $NS rollout status deploy $d --timeout=180s
done
D=/opt/course/4
course_dir "$D"

# 시작 상태 확인
kubectl -n $NS get pod
