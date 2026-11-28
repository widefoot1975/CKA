#!/usr/bin/env bash
# q10 — Retained StorageClass and a PVC for a backup Job · 실습 후 정리
# 실행: bash cleanup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-bern --ignore-not-found --wait=true
kubectl get pv -o jsonpath='{range .items[?(@.spec.claimRef.namespace=="project-bern")]}{.metadata.name}{"\n"}{end}' \
  | xargs -r kubectl delete pv
kubectl delete sc local-backup --ignore-not-found
rm -rf /opt/course/10
