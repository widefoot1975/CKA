#!/usr/bin/env bash
# q07 — Scripts that report node and pod resource usage · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
D=/opt/course/7
course_dir "$D"

# metrics-server — Killercoda 에는 기본으로 없다. kubelet 인증서가 자체 서명이라 --kubelet-insecure-tls 를 붙인다
if ! kubectl -n kube-system get deploy metrics-server >/dev/null 2>&1; then
  kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/download/v0.8.0/components.yaml
  kubectl -n kube-system patch deploy metrics-server --type=json     -p '[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--kubelet-insecure-tls"}]'
fi
kubectl -n kube-system rollout status deploy metrics-server --timeout=180s

# 시작 상태 확인: kubectl top 이 응답할 때까지 (처음엔 1분 정도 걸린다)
for _ in $(seq 1 30); do kubectl top node >/dev/null 2>&1 && break; sleep 5; done
kubectl top node || echo "주의: 아직 metrics 가 없습니다. 잠시 뒤 kubectl top node 로 다시 확인하세요"
