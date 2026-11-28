#!/usr/bin/env bash
# q01 — Fill a ConfigMap with correct cluster DNS names · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

for ns in lima-control lima-workload; do kubectl delete ns $ns --ignore-not-found --wait=true; done
kubectl create ns lima-workload
kubectl create ns lima-control

kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: department, namespace: lima-workload}
spec:
  clusterIP: None
  selector: {app: department}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: department, namespace: lima-workload}
spec:
  replicas: 2
  selector: {matchLabels: {app: department}}
  template:
    metadata: {labels: {app: department}}
    spec:
      containers: [{name: httpd, image: "httpd:2-alpine"}]
---
apiVersion: v1
kind: Service
metadata: {name: section, namespace: lima-workload}
spec:
  clusterIP: None
  selector: {app: section}
  ports: [{port: 80}]
---
apiVersion: v1
kind: Pod
metadata: {name: section100, namespace: lima-workload, labels: {app: section}}
spec:
  hostname: section100
  subdomain: section
  containers: [{name: httpd, image: "httpd:2-alpine"}]
---
apiVersion: v1
kind: Pod
metadata: {name: section200, namespace: lima-workload, labels: {app: section}}
spec:
  hostname: section200
  subdomain: section
  containers: [{name: httpd, image: "httpd:2-alpine"}]
---
apiVersion: v1
kind: ConfigMap
metadata: {name: control-config, namespace: lima-control}
data:
  DNS_1: kubernetes.default.svc.cluster
  DNS_2: department.lima-workload.cluster.local
  DNS_3: section100.lima-workload.svc.cluster.local
  DNS_4: 1.2.3.4.kube-system.pod.cluster.local
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: controller, namespace: lima-control}
spec:
  replicas: 2
  selector: {matchLabels: {app: controller}}
  template:
    metadata: {labels: {app: controller}}
    spec:
      containers:
      - name: controller
        image: busybox:1
        command: ["sh", "-c", "sleep 1d"]
        envFrom:
        - configMapRef: {name: control-config}
        readinessProbe:
          exec:
            command: ["sh", "-c", "nslookup $DNS_1 && nslookup $DNS_2 && nslookup $DNS_3 && nslookup $DNS_4"]
          periodSeconds: 10
          timeoutSeconds: 8
EOF
kubectl -n lima-workload rollout status deploy department --timeout=120s
kubectl -n lima-workload wait --for=condition=Ready pod section100 section200 --timeout=120s

# 시작 상태 확인: controller Pod 는 Running 이지만 READY 0/1
sleep 15
kubectl -n lima-control get pod
kubectl -n lima-control get cm control-config -o yaml | grep DNS_
