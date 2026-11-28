#!/usr/bin/env bash
# q03 — Scale down the workload that owns two pods · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-h800
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl create ns $NS

kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: o3db
  namespace: project-h800
spec:
  clusterIP: None
  selector:
    app: o3db
  ports:
  - port: 80
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: o3db
  namespace: project-h800
spec:
  serviceName: o3db
  replicas: 2
  selector:
    matchLabels:
      app: o3db
  template:
    metadata:
      labels:
        app: o3db
    spec:
      containers:
      - name: db
        image: nginx:1-alpine
EOF
kubectl -n $NS create deployment o3-api --image=nginx:1-alpine
kubectl -n $NS rollout status sts o3db --timeout=180s

# 시작 상태 확인: o3db-0, o3db-1 이 Running
kubectl -n $NS get pod
