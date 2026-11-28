#!/usr/bin/env bash
# q04 — Readiness probe that waits for another Service · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

kubectl delete pod ready-if-service-ready am-i-ready --ignore-not-found --wait=true
kubectl delete svc service-am-i-ready --ignore-not-found
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: service-am-i-ready
  namespace: default
spec:
  selector:
    id: cross-server-ready
  ports:
  - port: 80
EOF

# 시작 상태 확인: 엔드포인트 없음
kubectl get endpointslice -l kubernetes.io/service-name=service-am-i-ready
