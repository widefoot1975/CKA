#!/usr/bin/env bash
# q09 — Call the Kubernetes API from inside a pod with its ServiceAccount · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
NS=project-swan
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl create ns $NS
kubectl -n $NS create serviceaccount secret-reader
kubectl -n $NS create secret generic read-me   --from-literal=token=swan-1234
kubectl -n $NS create secret generic read-me-2 --from-literal=token=swan-5678

kubectl delete clusterrolebinding sim-a-secret-reader --ignore-not-found
kubectl delete clusterrole sim-a-secret-reader --ignore-not-found
kubectl create clusterrole sim-a-secret-reader --verb=get,list --resource=secrets
kubectl create clusterrolebinding sim-a-secret-reader --clusterrole=sim-a-secret-reader --serviceaccount=$NS:secret-reader

D=/opt/course/9
course_dir "$D"

# 시작 상태 확인: SA 는 있고 Pod api-contact 는 없다
kubectl -n $NS get sa,secret,pod
kubectl auth can-i list secrets -A --as system:serviceaccount:$NS:secret-reader
