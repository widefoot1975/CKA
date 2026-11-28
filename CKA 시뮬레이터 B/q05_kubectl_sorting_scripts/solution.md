# q05 — Scripts that list pods sorted by age and by UID · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Create two shell scripts that call `kubectl`.
>
> 1. `/opt/course/5/find_pods.sh` lists all Pods in all Namespaces sorted by creation time (`metadata.creationTimestamp`).
> 2. `/opt/course/5/find_pods_uid.sh` lists all Pods in all Namespaces sorted by `metadata.uid`.

**해석**

`kubectl` 을 호출하는 셸 스크립트 두 개를 만든다.

1. `/opt/course/5/find_pods.sh` 는 모든 Namespace의 Pod를 생성 시각(`metadata.creationTimestamp`) 순으로 나열한다.
2. `/opt/course/5/find_pods_uid.sh` 는 모든 Namespace의 Pod를 `metadata.uid` 순으로 나열한다.

## 모범 풀이

```bash
echo 'kubectl get pod -A --sort-by=.metadata.creationTimestamp' > /opt/course/5/find_pods.sh
echo 'kubectl get pod -A --sort-by=.metadata.uid'               > /opt/course/5/find_pods_uid.sh
bash /opt/course/5/find_pods.sh | tail -3
bash /opt/course/5/find_pods_uid.sh | head -3
```

`--sort-by` 는 jsonpath 식을 받습니다. `{}` 없이 `.metadata.uid` 만 써도 되고 `'{.metadata.uid}'` 도 됩니다.

## 검증

```bash
bash /opt/course/5/find_pods.sh >/dev/null && bash /opt/course/5/find_pods_uid.sh >/dev/null && echo ok
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `kubectl get ... --sort-by=<jsonpath>`. 이벤트 정렬(q15)도 같은 옵션.

## 참고 문서

- https://kubernetes.io/docs/reference/kubectl/quick-reference/#viewing-and-finding-resources

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q06 →](../q06_fix_kubelet_service/question.md)
