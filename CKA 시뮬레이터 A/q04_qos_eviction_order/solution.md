# q04 — Identify the pods evicted first under resource pressure · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Look at all Pods in Namespace `project-c13`.
>
> 1. Determine which Pods would most likely be killed first if a node ran out of CPU or memory.
> 2. Write the names of those Pods to `/opt/course/4/pods-terminated-first.txt`, one per line.

**해석**

Namespace `project-c13` 의 모든 Pod를 살펴본다.

1. 노드의 CPU나 메모리가 부족해지면 가장 먼저 종료될 가능성이 높은 Pod가 무엇인지 판단한다.
2. 그 Pod 이름을 한 줄에 하나씩 `/opt/course/4/pods-terminated-first.txt` 에 쓴다.

## 모범 풀이

판단 기준은 **QoS 클래스**입니다. 축출(eviction) 우선순위는 `BestEffort` → `Burstable` → `Guaranteed` 순입니다.

| QoS | 조건 |
|---|---|
| BestEffort | 모든 컨테이너에 requests·limits 가 하나도 없음 |
| Burstable | 일부 컨테이너에만, 또는 requests < limits |
| Guaranteed | 모든 컨테이너가 cpu·memory 모두 requests = limits |

```bash
kubectl -n project-c13 get pod \
  -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.status.qosClass}{"\n"}{end}'

kubectl -n project-c13 get pod \
  -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.status.qosClass}{"\n"}{end}' \
  | awk '$2=="BestEffort"{print $1}' > /opt/course/4/pods-terminated-first.txt
```

`describe pod | grep -A3 Requests` 로 리소스 설정을 직접 봐도 되지만 `status.qosClass` 가 가장 빠릅니다.

## 검증

```bash
cat /opt/course/4/pods-terminated-first.txt
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: "먼저 종료될 Pod" = requests/limits 가 없는 BestEffort. Pod 이름 전체(해시 포함)를 적는다.

## 참고 문서

- https://kubernetes.io/docs/concepts/workloads/pods/pod-qos/
- https://kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q05 →](../q05_kustomize_hpa/question.md)
