#!/usr/bin/env bash
# q02 — Install an operator with Helm and create its custom resource · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl -n minio delete tenant --all --ignore-not-found 2>/dev/null || true
helm -n minio uninstall minio-operator >/dev/null 2>&1 || true
kubectl delete ns minio --ignore-not-found
# 차트가 깐 CRD 는 helm uninstall 로 지워지지 않는다
kubectl get crd -o name | grep 'min\.io' | xargs -r kubectl delete
D=/opt/course/2
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
