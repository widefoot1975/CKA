#!/usr/bin/env bash
# q05 — Replace a custom autoscaler with an HPA in Kustomize overlays · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
D=/opt/course/5
for ns in api-gateway-staging api-gateway-prod; do kubectl delete ns $ns --ignore-not-found --wait=true; done
course_dir "$D"
B=$D/api-gateway
mkdir -p $B/base $B/staging $B/prod

# 1) base
cat > $B/base/kustomization.yaml <<'EOF'
resources:
- api-gateway.yaml
EOF
cat > $B/base/api-gateway.yaml <<'EOF'
apiVersion: v1
kind: ServiceAccount
metadata:
  name: api-gateway
  namespace: NAMESPACE_REPLACE
---
apiVersion: v1
kind: ConfigMap
metadata:
  name: horizontal-scaling-config
  namespace: NAMESPACE_REPLACE
data:
  horizontal-scaling: "70"
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-gateway
  namespace: NAMESPACE_REPLACE
spec:
  replicas: 1
  selector:
    matchLabels:
      id: api-gateway
  template:
    metadata:
      labels:
        id: api-gateway
    spec:
      serviceAccountName: api-gateway
      containers:
      - name: httpd
        image: httpd:2-alpine
        resources:
          requests:
            cpu: 10m
EOF

# 2) overlay — namespace 를 바꾸고 ConfigMap 값과 Deployment 라벨을 패치한다
overlay() {   # 이름 스케일값
  cat > $B/$1/kustomization.yaml <<EOF
namespace: api-gateway-$1
resources:
- ../base
patches:
- path: api-gateway.yaml
EOF
  cat > $B/$1/api-gateway.yaml <<EOF
apiVersion: v1
kind: ConfigMap
metadata:
  name: horizontal-scaling-config
data:
  horizontal-scaling: "$2"
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-gateway
  labels:
    env: $1
EOF
}
overlay staging 60
overlay prod 80

# 3) 적용 — 문제 설명대로 kustomize 결과를 apply
for o in staging prod; do
  kubectl create ns api-gateway-$o
  kubectl kustomize $B/$o | kubectl apply -f -
done

# 시작 상태 확인: 두 namespace 에 Deployment 와 ConfigMap, HPA 는 없음
kubectl get deploy,cm,hpa -n api-gateway-staging
kubectl get deploy,cm,hpa -n api-gateway-prod
