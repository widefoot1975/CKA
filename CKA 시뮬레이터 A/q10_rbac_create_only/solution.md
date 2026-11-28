# q10 — ServiceAccount allowed only to create Secrets and ConfigMaps · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `project-hamster`.
>
> 1. Create ServiceAccount `processor`.
> 2. Create a Role `processor` that allows only the `create` verb on Secrets and ConfigMaps.
> 3. Create a RoleBinding `processor` that grants the Role to the ServiceAccount.

**해석**

Namespace `project-hamster` 에서 작업한다.

1. ServiceAccount `processor` 를 만든다.
2. Secret과 ConfigMap에 대해 `create` 동작만 허용하는 Role `processor` 를 만든다.
3. Role을 ServiceAccount에 부여하는 RoleBinding `processor` 를 만든다.

## 모범 풀이

```bash
NS=project-hamster
kubectl -n $NS create serviceaccount processor
kubectl -n $NS create role processor --verb=create --resource=secrets,configmaps
kubectl -n $NS create rolebinding processor --role=processor --serviceaccount=$NS:processor
```

동사가 하나이므로 명령형으로 충분합니다. `--serviceaccount` 형식은 `<namespace>:<name>` 입니다.

## 검증

```bash
SA=system:serviceaccount:project-hamster:processor
kubectl -n project-hamster auth can-i create secrets    --as $SA   # yes
kubectl -n project-hamster auth can-i create configmaps --as $SA   # yes
kubectl -n project-hamster auth can-i get secrets       --as $SA   # no
kubectl -n default         auth can-i create secrets    --as $SA   # no
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: "only create" → 동사는 create 하나. 검증은 허용·거부 양쪽을 모두 `auth can-i` 로 확인한다.

## 참고 문서

- https://kubernetes.io/docs/reference/access-authn-authz/rbac/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q11 →](../q11_daemonset_all_nodes/question.md)
