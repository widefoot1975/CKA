# q16 — List namespaced resource types and find the busiest namespace · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Answer files go to `/opt/course/16` on `controlplane`.
>
> 1. Write the names of all namespaced resource types (Pod, Secret, ConfigMap, ...) to `/opt/course/16/resources.txt`.
> 2. Among the `project-*` Namespaces, find the one with the most Roles and write its name and Role count to `/opt/course/16/crowded-namespace.txt`.

**해석**

답안 파일은 `controlplane` 의 `/opt/course/16` 에 쓴다.

1. namespace 범위의 모든 리소스 종류(Pod, Secret, ConfigMap 등) 이름을 `/opt/course/16/resources.txt` 에 쓴다.
2. `project-*` Namespace 가운데 Role이 가장 많은 곳을 찾아 이름과 Role 수를 `/opt/course/16/crowded-namespace.txt` 에 쓴다.

## 모범 풀이

```bash
kubectl api-resources --namespaced -o name > /opt/course/16/resources.txt

for ns in $(kubectl get ns -o name | grep '/project-' | cut -d/ -f2); do
  echo "$ns $(kubectl -n $ns get role --no-headers 2>/dev/null | wc -l)"
done | sort -k2 -n | tail -1
echo "<namespace> with <N> roles" > /opt/course/16/crowded-namespace.txt
```

`--namespaced` 가 없으면 Node·PV 같은 클러스터 범위 리소스도 섞입니다. Role이 0개인 namespace는 `No resources found` 가 stderr로 나가므로 `2>/dev/null` 을 붙입니다.

## 검증

```bash
grep -cx pods /opt/course/16/resources.txt     # 1
cat /opt/course/16/crowded-namespace.txt
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `kubectl api-resources --namespaced -o name`. 개수 세기는 `--no-headers | wc -l`.

## 참고 문서

- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_api-resources/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q17 →](../q17_operator_rbac_kustomize/question.md)
