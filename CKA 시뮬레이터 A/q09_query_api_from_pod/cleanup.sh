#!/usr/bin/env bash
# q09 — Call the Kubernetes API from inside a pod with its ServiceAccount · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-swan --ignore-not-found
kubectl delete clusterrolebinding sim-a-secret-reader --ignore-not-found
kubectl delete clusterrole sim-a-secret-reader --ignore-not-found
D=/opt/course/9
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
