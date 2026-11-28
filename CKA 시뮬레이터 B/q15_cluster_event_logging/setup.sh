#!/usr/bin/env bash
# q15 — Capture events caused by killing kube-proxy · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
course_dir /opt/course/15
kubectl -n kube-system get pod -l k8s-app=kube-proxy -o wide
