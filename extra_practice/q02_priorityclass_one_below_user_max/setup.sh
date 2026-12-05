#!/usr/bin/env bash
# x02 — PriorityClass one below the user-defined maximum · 사전 환경 설정
# 실행: bash setup.sh   (k8s-c1 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

# 0) 이전 실습 흔적 정리
kubectl delete priorityclass high-priority --ignore-not-found
kubectl delete ns prio --ignore-not-found --wait=true

# 1) 사용자가 만들어 둔 PriorityClass (system-* 두 개는 클러스터에 원래 있음)
cat <<'YAML' | kubectl apply -f -
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata:
  name: user-batch
value: 1000
globalDefault: false
description: "Batch jobs"
---
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata:
  name: user-critical
value: 900000
globalDefault: false
description: "Most important user workload"
YAML

# 2) 네임스페이스와 이미 실행 중인 Deployment (priorityClassName 없음)
kubectl create ns prio
cat <<'YAML' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
  namespace: prio
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
      - name: web
        image: nginx:1.27-alpine
        resources:
          requests:
            cpu: 10m
            memory: 16Mi
YAML
kubectl -n prio rollout status deploy web-app

# 3) 시작 상태 확인
kubectl get pc --sort-by=.value
kubectl -n prio get pods \
  -o custom-columns=NAME:.metadata.name,CLASS:.spec.priorityClassName,PRIORITY:.spec.priority
