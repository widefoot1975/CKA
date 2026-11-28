#!/usr/bin/env bash
# q13 — Migrate Ingress rules to an HTTPRoute with header matching · 사전 환경 설정
# 실행: bash setup.sh   (k8s-c1 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다 (쓰기 권한이 없으면 sudo)
  rm -rf "$1" 2>/dev/null || sudo rm -rf "$1"
  mkdir -p "$1" 2>/dev/null || { sudo mkdir -p "$1"; sudo chown "$(id -u):$(id -g)" "$1"; }
}
NS=project-r500

# 1) Gateway API CRD + NGINX Gateway Fabric (이미 있으면 그대로 적용됨)
kubectl apply --server-side -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.6.1/standard-install.yaml
kubectl apply --server-side -f https://raw.githubusercontent.com/nginx/nginx-gateway-fabric/v2.7.2/deploy/crds.yaml
kubectl apply -f https://raw.githubusercontent.com/nginx/nginx-gateway-fabric/v2.7.2/deploy/nodeport/deploy.yaml
kubectl -n nginx-gateway rollout status deploy nginx-gateway --timeout=180s

# 2) 이전 실습 흔적 정리 후 백엔드와 Gateway
kubectl delete ns $NS --ignore-not-found --wait=true
kubectl create ns $NS
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: web-desktop, namespace: project-r500}
spec:
  selector: {matchLabels: {app: web-desktop}}
  template:
    metadata: {labels: {app: web-desktop}}
    spec:
      containers:
      - {name: echo, image: hashicorp/http-echo:1.0, args: ["-text=desktop"]}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: web-mobile, namespace: project-r500}
spec:
  selector: {matchLabels: {app: web-mobile}}
  template:
    metadata: {labels: {app: web-mobile}}
    spec:
      containers:
      - {name: echo, image: hashicorp/http-echo:1.0, args: ["-text=mobile"]}
---
apiVersion: v1
kind: Service
metadata: {name: web-desktop, namespace: project-r500}
spec: {selector: {app: web-desktop}, ports: [{port: 80, targetPort: 5678}]}
---
apiVersion: v1
kind: Service
metadata: {name: web-mobile, namespace: project-r500}
spec: {selector: {app: web-mobile}, ports: [{port: 80, targetPort: 5678}]}
---
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: main, namespace: project-r500}
spec:
  gatewayClassName: nginx
  listeners:
  - name: http
    port: 80
    protocol: HTTP
    allowedRoutes:
      namespaces: {from: Same}
EOF
kubectl -n $NS rollout status deploy web-desktop --timeout=120s
kubectl -n $NS rollout status deploy web-mobile --timeout=120s

# 3) 옮길 옛 Ingress (클러스터에는 적용하지 않는다)
D=/opt/course/13
course_dir "$D"
cat > "$D/ingress.yaml" <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: traffic-director
  namespace: project-r500
spec:
  ingressClassName: nginx
  rules:
  - http:
      paths:
      - path: /desktop
        pathType: Prefix
        backend:
          service:
            name: web-desktop
            port:
              number: 80
      - path: /mobile
        pathType: Prefix
        backend:
          service:
            name: web-mobile
            port:
              number: 80
EOF

# 4) Gateway 주소 — NGF 가 Gateway 마다 만드는 Service(main-nginx)의 NodePort
for _ in $(seq 1 60); do
  NP=$(kubectl -n $NS get svc main-nginx -o jsonpath='{.spec.ports[0].nodePort}' 2>/dev/null || true)
  [ -n "$NP" ] && break; sleep 2
done
[ -n "$NP" ] || { echo "Service main-nginx 가 생기지 않았습니다: kubectl -n $NS get svc,gateway 확인"; exit 1; }
IP=$(kubectl get nodes -o jsonpath='{.items[0].status.addresses[?(@.type=="InternalIP")].address}')
echo "http://r500.gateway:$NP" > "$D/gateway-url"
if [ -w /etc/hosts ] || sudo -n true 2>/dev/null; then
  sudo sed -i '/ r500\.gateway$/d' /etc/hosts
  echo "$IP r500.gateway" | sudo tee -a /etc/hosts >/dev/null
else
  echo "주의: /etc/hosts 에 '$IP r500.gateway' 를 직접 추가하세요"
fi

# 시작 상태 확인: 라우트가 없으니 404
kubectl -n $NS get gateway,svc,pod
echo "Gateway 주소: $(cat "$D/gateway-url")"
curl -s -o /dev/null -w '%{http_code}\n' "$(cat "$D/gateway-url")/desktop" || true
