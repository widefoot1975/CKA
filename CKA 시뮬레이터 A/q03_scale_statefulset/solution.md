# q03 — Scale down the workload that owns two pods · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Namespace `project-h800` contains two Pods whose names start with `o3db-`.
>
> 1. Find out which controller manages these Pods.
> 2. Reduce it to a single replica to save resources.

**해석**

Namespace `project-h800` 에 이름이 `o3db-` 로 시작하는 Pod가 두 개 있다.

1. 이 Pod들을 관리하는 컨트롤러가 무엇인지 찾는다.
2. 리소스 절약을 위해 레플리카를 하나로 줄인다.

## 모범 풀이

```bash
kubectl -n project-h800 get pod | grep o3db          # o3db-0, o3db-1 → 순번 이름 = StatefulSet 의 신호
kubectl -n project-h800 get deploy,ds,sts | grep o3db
kubectl -n project-h800 scale sts o3db --replicas=1
```

Pod 이름이 `-0`, `-1` 처럼 순번으로 끝나면 StatefulSet일 가능성이 큽니다. 확실히 하려면
`kubectl get pod o3db-0 -o jsonpath='{.metadata.ownerReferences[0].kind}'` 로 소유자를 봅니다.
**Pod를 직접 지우면 컨트롤러가 곧바로 다시 만듭니다.**

## 검증

```bash
kubectl -n project-h800 get sts o3db     # READY 1/1
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Pod를 줄이라는 요구는 항상 소유 컨트롤러를 바꾸라는 뜻이다. `ownerReferences` 로 확인한다.

## 참고 문서

- https://kubernetes.io/docs/tasks/run-application/scale-stateful-set/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q04 →](../q04_qos_eviction_order/question.md)
