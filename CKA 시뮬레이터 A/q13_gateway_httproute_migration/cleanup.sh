#!/usr/bin/env bash
# q13 — Migrate Ingress rules to an HTTPRoute with header matching · 실습 후 정리
# 실행: bash cleanup.sh   (k8s-c1 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete ns project-r500 --ignore-not-found
if [ -w /etc/hosts ] || sudo -n true 2>/dev/null; then sudo sed -i '/ r500\.gateway$/d' /etc/hosts; fi
D=/opt/course/13
rm -rf "$D" 2>/dev/null || sudo rm -rf "$D"
