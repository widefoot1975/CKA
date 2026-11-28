# q17 — Fix operator RBAC and add a custom resource through Kustomize · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> The Kustomize config in `/opt/course/17/operator` (a `base` and a `prod` overlay) installs a small operator that works with CRDs. It was deployed with `kubectl kustomize /opt/course/17/operator/prod | kubectl apply -f -`. Make every change in the base.
>
> 1. The operator must be able to `list` some custom resources. Read its logs to find out which ones and extend Role `operator-role` accordingly.
> 2. Add a new `Student` resource named `student4` with any name and description.
> 3. Deploy the changed config to prod.

**해석**

`/opt/course/17/operator` 의 Kustomize 구성(`base` + `prod` overlay)은 CRD를 다루는 작은 operator를 설치한다. `kubectl kustomize /opt/course/17/operator/prod | kubectl apply -f -` 로 배포되어 있다. 변경은 모두 base에서 한다.

1. operator가 어떤 커스텀 리소스를 `list` 해야 하는지 로그에서 찾아 Role `operator-role` 에 권한을 추가한다.
2. 이름과 설명이 아무것이나 들어간 `Student` 리소스 `student4` 를 추가한다.
3. 바꾼 구성을 prod에 배포한다.

## 모범 풀이

```bash
cd /opt/course/17/operator
kubectl kustomize prod | less
kubectl -n operator-prod logs deploy/operator --tail=10
# ... cannot list resource "students" in API group "education.example.com" ...
# ... cannot list resource "classes" ...
```

`base/rbac.yaml` 의 Role 규칙에 추가합니다. 명령으로 규칙을 만들어 복사해도 됩니다.

```bash
kubectl -n operator-prod create role x --verb=list --resource=students.education.example.com,classes.education.example.com \
  --dry-run=client -o yaml
```

```yaml
- apiGroups: ["education.example.com"]
  resources: ["students", "classes"]
  verbs: ["list"]
```

`base/students.yaml` 에 하나 추가합니다(기존 항목 형식을 따른다).

```yaml
---
apiVersion: education.example.com/v1
kind: Student
metadata:
  name: student4
spec:
  name: Ada
  description: Likes Kubernetes scheduling
```

```bash
kubectl kustomize prod | kubectl apply -f -
```

## 검증

```bash
kubectl -n operator-prod get student
kubectl -n operator-prod logs deploy/operator --tail=6     # Forbidden 이 사라짐
kubectl auth can-i list students.education.example.com -n operator-prod --as system:serviceaccount:operator-prod:operator
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: CRD 리소스 RBAC는 apiGroup이 CRD의 group이다. 로그의 Forbidden 메시지가 resource·group을 그대로 알려 준다.

## 참고 문서

- https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/
- https://kubernetes.io/docs/reference/access-authn-authz/rbac/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md)
