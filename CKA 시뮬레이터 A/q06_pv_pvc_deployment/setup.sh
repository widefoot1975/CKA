#!/usr/bin/env bash
# q06 — Static PV, matching PVC and a Deployment that mounts it · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-t230
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl delete pv safari-pv --ignore-not-found
kubectl create ns $NS

# 시작 상태 확인: namespace 는 비어 있고 safari-pv 는 없다. default StorageClass 유무도 본다
kubectl -n $NS get all,pvc
kubectl get sc
