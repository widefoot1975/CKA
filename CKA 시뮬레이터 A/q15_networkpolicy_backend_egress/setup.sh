#!/usr/bin/env bash
# q15 — Restrict a backend to two database ports with an egress policy · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

NS=project-snake
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl create ns $NS

kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: backend-0, namespace: project-snake, labels: {app: backend}}
spec:
  containers:
  - {name: backend, image: nginx:1-alpine}
---
apiVersion: v1
kind: Pod
metadata: {name: db1-0, namespace: project-snake, labels: {app: db1}}
spec:
  containers:
  - {name: db1, image: hashicorp/http-echo:1.0, args: ["-listen=:1111", "-text=database one"]}
---
apiVersion: v1
kind: Pod
metadata: {name: db2-0, namespace: project-snake, labels: {app: db2}}
spec:
  containers:
  - {name: db2, image: hashicorp/http-echo:1.0, args: ["-listen=:2222", "-text=database two"]}
---
apiVersion: v1
kind: Pod
metadata: {name: vault-0, namespace: project-snake, labels: {app: vault}}
spec:
  containers:
  - {name: vault, image: hashicorp/http-echo:1.0, args: ["-listen=:3333", "-text=vault secret storage"]}
EOF
kubectl -n $NS wait --for=condition=Ready pod --all --timeout=120s

# 시작 상태 확인: backend 에서 세 곳 모두 접속된다
kubectl -n $NS get pod -L app -o wide
for p in db1-0:1111 db2-0:2222 vault-0:3333; do
  IP=$(kubectl -n $NS get pod "${p%:*}" -o jsonpath='{.status.podIP}')
  printf '%s → ' "$p"; kubectl -n $NS exec backend-0 -- curl -s -m2 "$IP:${p#*:}" || echo "(접속 실패)"
done
