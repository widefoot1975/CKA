#!/usr/bin/env bash
# q10 — ServiceAccount allowed only to create Secrets and ConfigMaps · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-hamster
kubectl create ns $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl -n $NS delete rolebinding processor --ignore-not-found
kubectl -n $NS delete role processor --ignore-not-found
kubectl -n $NS delete serviceaccount processor --ignore-not-found

# 시작 상태 확인: processor 관련 오브젝트가 없다
kubectl -n $NS get sa,role,rolebinding
