#!/usr/bin/env bash
# q16 — List namespaced resource types and find the busiest namespace · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
for ns in project-orion project-lyra project-vega project-draco; do kubectl delete ns $ns --ignore-not-found --wait=true; done
mk() {   # namespace Role수
  kubectl create ns "$1"
  for i in $(seq 1 "$2"); do kubectl -n "$1" create role "role-$i" --verb=get --resource=pods >/dev/null; done
}
mk project-orion 3
mk project-lyra 8
mk project-vega 5
mk project-draco 0
course_dir /opt/course/16
kubectl get ns | grep project-
