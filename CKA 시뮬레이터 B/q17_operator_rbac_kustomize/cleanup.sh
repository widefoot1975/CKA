#!/usr/bin/env bash
# q17 — Fix operator RBAC and add a custom resource through Kustomize · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

D=/opt/course/17/operator
if [ -d $D/prod ]; then kubectl kustomize $D/prod | kubectl delete --ignore-not-found -f - >/dev/null 2>&1 || true; fi
kubectl delete ns operator-prod --ignore-not-found
kubectl delete crd students.education.example.com classes.education.example.com --ignore-not-found
rm -rf /opt/course/17
