# q09 — Call the Kubernetes API from inside a pod with its ServiceAccount · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> ServiceAccount `secret-reader` exists in Namespace `project-swan`.
>
> 1. Create Pod `api-contact` (image `nginx:1-alpine`) in `project-swan` that runs as this ServiceAccount.
> 2. From inside the Pod, use `curl` against the Kubernetes API to list all Secrets.
> 3. Save the API response to `/opt/course/9/result.json` on `controlplane`.

**해석**

Namespace `project-swan` 에 ServiceAccount `secret-reader` 가 있다.

1. `project-swan` 에 이 ServiceAccount로 동작하는 Pod `api-contact`(이미지 `nginx:1-alpine`)를 만든다.
2. Pod 안에서 `curl` 로 쿠버네티스 API를 호출해 모든 Secret을 조회한다.
3. API 응답을 `controlplane` 의 `/opt/course/9/result.json` 에 저장한다.

## 모범 풀이

```bash
kubectl -n project-swan run api-contact --image=nginx:1-alpine \
  --overrides='{"spec":{"serviceAccountName":"secret-reader"}}'
# 또는 --dry-run=client -o yaml 로 뽑아 spec.serviceAccountName 을 추가

kubectl -n project-swan exec -it api-contact -- sh
```

```sh
SA=/var/run/secrets/kubernetes.io/serviceaccount
TOKEN=$(cat $SA/token)
curl --cacert $SA/ca.crt -H "Authorization: Bearer $TOKEN" \
  https://kubernetes.default/api/v1/secrets > /tmp/result.json
exit
```

```bash
kubectl -n project-swan exec api-contact -- cat /tmp/result.json > /opt/course/9/result.json
```

"모든 Secret" 이므로 namespace를 붙이지 않은 `/api/v1/secrets` 를 호출합니다(ClusterRole 권한이 있어야 성공).
토큰 없이 부르면 `system:anonymous` 로 403이 납니다. `-k` 로 TLS 검증을 끄는 대신 SA의 `ca.crt` 를 쓰는 것이 정석입니다.

## 검증

```bash
head -5 /opt/course/9/result.json     # "kind": "SecretList"
kubectl auth can-i list secrets -A --as system:serviceaccount:project-swan:secret-reader
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: SA 토큰·CA 위치는 `/var/run/secrets/kubernetes.io/serviceaccount/`. API 서버 주소는 `https://kubernetes.default`.

## 참고 문서

- https://kubernetes.io/docs/tasks/run-application/access-api-from-pod/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q10 →](../q10_rbac_create_only/question.md)
