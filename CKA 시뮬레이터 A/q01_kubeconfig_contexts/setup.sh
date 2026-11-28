#!/usr/bin/env bash
# q01 — Extract information from a kubeconfig file · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
D=/opt/course/1
course_dir "$D"
KC=$D/kubeconfig
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

# 1) 클러스터 항목 — 지금 쓰는 kubeconfig 의 주소와 CA 를 그대로 쓴다
SERVER=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
CA=$(kubectl config view --minify --raw -o jsonpath='{.clusters[0].cluster.certificate-authority-data}')
kubectl config --kubeconfig "$KC" set-cluster kubernetes --server="$SERVER" >/dev/null
if [ -n "$CA" ]; then kubectl config --kubeconfig "$KC" set clusters.kubernetes.certificate-authority-data "$CA" >/dev/null; fi

# 2) 사용자 세 명 — 연습용 자체 서명 인증서를 kubeconfig 안에 넣는다
for u in admin account-0027 account-0028; do
  openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj "/CN=$u@internal" \
    -keyout "$T/$u.key" -out "$T/$u.crt" 2>/dev/null
  kubectl config --kubeconfig "$KC" set-credentials "$u@internal" \
    --client-certificate="$T/$u.crt" --client-key="$T/$u.key" --embed-certs=true >/dev/null
done

# 3) context 세 개, 현재 context 는 cluster-w200
kubectl config --kubeconfig "$KC" set-context cluster-admin --cluster=kubernetes --user=admin@internal >/dev/null
kubectl config --kubeconfig "$KC" set-context cluster-w100  --cluster=kubernetes --user=account-0027@internal >/dev/null
kubectl config --kubeconfig "$KC" set-context cluster-w200  --cluster=kubernetes --user=account-0028@internal >/dev/null
kubectl config --kubeconfig "$KC" use-context cluster-w200 >/dev/null

# 4) 시작 상태 확인
kubectl --kubeconfig "$KC" config get-contexts
