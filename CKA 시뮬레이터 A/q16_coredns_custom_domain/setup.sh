#!/usr/bin/env bash
# q16 — Back up CoreDNS config and add a second cluster domain · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
ORIG=$HOME/.sa16-Corefile
if [ ! -f "$ORIG" ]; then
  kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' > "$ORIG"
  sed -i 's/ custom-domain / /' "$ORIG"   # 이전 실습 흔적이 섞여 있었다면 걷어 낸다
fi
if kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' | grep -q custom-domain; then
  kubectl -n kube-system create configmap coredns --from-file=Corefile="$ORIG" --dry-run=client -o yaml | kubectl apply -f -
  kubectl -n kube-system rollout restart deploy coredns
  kubectl -n kube-system rollout status deploy coredns --timeout=120s
fi
D=/opt/course/16
course_dir "$D"

# 시작 상태 확인: kubernetes 플러그인 줄에 cluster.local 만 있다
kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' | grep -n 'kubernetes '
