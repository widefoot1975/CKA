#!/usr/bin/env bash
# q17 — Fix operator RBAC and add a custom resource through Kustomize · 사전 환경 설정
# 실행: bash setup.sh   (controlplane 에서 실행, 여러 번 실행해도 안전)
set -euo pipefail

course_dir() {   # /opt/course/<n> 를 비우고 다시 만든다
  rm -rf "$1"; mkdir -p "$1"
}
IMG=${IMG:-alpine/k8s:1.34.1}
D=/opt/course/17/operator
if [ -d $D/prod ]; then kubectl kustomize $D/prod | kubectl delete --ignore-not-found -f - >/dev/null 2>&1 || true; fi
kubectl delete ns operator-prod --ignore-not-found --wait=true
course_dir /opt/course/17
mkdir -p $D/base $D/prod

cat > $D/base/kustomization.yaml <<'EOF'
resources:
- crds.yaml
- rbac.yaml
- operator.yaml
- students.yaml
- classes.yaml
EOF

cat > $D/base/crds.yaml <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: students.education.example.com
spec:
  group: education.example.com
  scope: Namespaced
  names: {plural: students, singular: student, kind: Student}
  versions:
  - name: v1
    served: true
    storage: true
    schema:
      openAPIV3Schema:
        type: object
        properties:
          spec:
            type: object
            properties:
              name: {type: string}
              description: {type: string}
---
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: classes.education.example.com
spec:
  group: education.example.com
  scope: Namespaced
  names: {plural: classes, singular: class, kind: Class}
  versions:
  - name: v1
    served: true
    storage: true
    schema:
      openAPIV3Schema:
        type: object
        properties:
          spec:
            type: object
            properties:
              name: {type: string}
              description: {type: string}
EOF

cat > $D/base/rbac.yaml <<'EOF'
apiVersion: v1
kind: ServiceAccount
metadata:
  name: operator
  namespace: NAMESPACE_REPLACE
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: operator-role
  namespace: NAMESPACE_REPLACE
rules:
- apiGroups: [""]
  resources: ["configmaps"]
  verbs: ["get"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: operator-rolebinding
  namespace: NAMESPACE_REPLACE
subjects:
- kind: ServiceAccount
  name: operator
  namespace: NAMESPACE_REPLACE
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: operator-role
EOF

cat > $D/base/operator.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: operator
  namespace: NAMESPACE_REPLACE
spec:
  replicas: 1
  selector:
    matchLabels: {app: operator}
  template:
    metadata:
      labels: {app: operator}
    spec:
      serviceAccountName: operator
      containers:
      - name: operator
        image: $IMG
        command: ["/bin/sh", "-c"]
        args:
        - |
          set -x
          while true; do
            kubectl get students
            kubectl get classes
            sleep 10
          done
EOF

cat > $D/base/students.yaml <<'EOF'
apiVersion: education.example.com/v1
kind: Student
metadata: {name: student1, namespace: NAMESPACE_REPLACE}
spec: {name: Mira, description: Writes great Helm charts}
---
apiVersion: education.example.com/v1
kind: Student
metadata: {name: student2, namespace: NAMESPACE_REPLACE}
spec: {name: Jun, description: Debugs CNI plugins for fun}
---
apiVersion: education.example.com/v1
kind: Student
metadata: {name: student3, namespace: NAMESPACE_REPLACE}
spec: {name: Sora, description: Knows every kubectl flag}
EOF

cat > $D/base/classes.yaml <<'EOF'
apiVersion: education.example.com/v1
kind: Class
metadata: {name: advanced, namespace: NAMESPACE_REPLACE}
spec: {name: Advanced, description: Cluster operations}
EOF

cat > $D/prod/kustomization.yaml <<'EOF'
namespace: operator-prod
resources:
- namespace.yaml
- ../base
patches:
- target: {kind: Deployment, name: operator}
  patch: |-
    - op: add
      path: /metadata/labels
      value: {project_id: prod-4f1c}
- target: {kind: RoleBinding, name: operator-rolebinding}
  patch: |-
    - op: replace
      path: /subjects/0/namespace
      value: operator-prod
EOF
cat > $D/prod/namespace.yaml <<'EOF'
apiVersion: v1
kind: Namespace
metadata:
  name: operator-prod
EOF

# 배포 — 처음에는 CRD 가 등록되기 전이라 CR 이 실패할 수 있어 CRD 를 먼저 기다린다
kubectl kustomize $D/prod | kubectl apply -f - || true
kubectl wait --for=condition=Established crd/students.education.example.com crd/classes.education.example.com --timeout=60s
kubectl kustomize $D/prod | kubectl apply -f -
kubectl -n operator-prod rollout status deploy operator --timeout=180s

# 시작 상태 확인: 로그에 Forbidden
sleep 5
kubectl -n operator-prod logs deploy/operator --tail=6
