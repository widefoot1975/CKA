# x02 — Create a PriorityClass one below the user maximum and apply it · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> A user has already created some PriorityClasses in the cluster. The running Deployment
> `web-app` in namespace `prio` must get a priority just below the highest of them.
>
> 1. Create a PriorityClass named `high-priority` whose value is exactly one less than the
>    highest value among the user-defined PriorityClasses (not the built-in `system-*` ones).
> 2. Apply PriorityClass `high-priority` to the existing Deployment `web-app` in namespace
>    `prio`, so that its Pods run with that priority.

**해석**

사용자가 클러스터에 PriorityClass 를 몇 개 만들어 두었다. 네임스페이스 `prio` 에서 실행 중인 Deployment
`web-app` 이 그중 가장 높은 것보다 바로 아래 우선순위를 가져야 한다.

1. 사용자 정의 PriorityClass(내장 `system-*` 제외) 중 가장 큰 값보다 정확히 1 작은 값으로 PriorityClass
   `high-priority` 를 만든다.
2. 네임스페이스 `prio` 의 기존 Deployment `web-app` 에 PriorityClass `high-priority` 를 적용해서 파드가 그
   우선순위로 실행되게 한다.

## 모범 풀이

**1) 사용자 정의 최댓값 찾기 → 1 작은 클래스 만들기**

```bash
kubectl get pc --sort-by=.value
# NAME                      VALUE        GLOBAL-DEFAULT   AGE
# user-batch                1000         false            ...
# user-critical             900000       false            ...   ← 사용자 정의 최댓값
# system-cluster-critical   2000000000   false            ...   ← 내장, 제외
# system-node-critical      2000001000   false            ...   ← 내장, 제외

kubectl create priorityclass high-priority --value=899999
```

`--global-default` 는 기본값이 `false` 이므로 붙이지 않습니다. 사용자 클래스가 많으면 아래처럼 뽑습니다.

```bash
kubectl get pc --no-headers | grep -v '^system-' | sort -k2 -n | tail -1
```

**2) 기존 Deployment 에 적용 — 파드 템플릿에 `priorityClassName`**

```bash
kubectl -n prio patch deploy web-app \
  -p '{"spec":{"template":{"spec":{"priorityClassName":"high-priority"}}}}'
kubectl -n prio rollout status deploy web-app
```

`kubectl -n prio edit deploy web-app` 으로 `spec.template.spec` 아래에 `priorityClassName: high-priority`
한 줄을 넣어도 됩니다. **`spec.template.spec`** 이어야 합니다. Deployment 의 `spec` 바로 아래에 넣으면 알 수
없는 필드라 거부되거나 무시됩니다.

**핵심 — 파드의 우선순위는 생성될 때 한 번 정해집니다.** Priority 어드미션 컨트롤러가 파드를 만들 때
`priorityClassName` 을 보고 `spec.priority` 에 값을 채웁니다. 실행 중인 파드는 바뀌지 않으므로 템플릿을
고쳐 롤아웃시켜야 합니다. 파드를 직접 `kubectl edit pod` 로 고치는 것은 불가능합니다(`priorityClassName` 은
파드 생성 후 바꿀 수 없는 필드).

## 검증

```bash
kubectl get pc high-priority
# NAME            VALUE    GLOBAL-DEFAULT   AGE
# high-priority   899999   false            1m
kubectl -n prio get deploy web-app -o jsonpath='{.spec.template.spec.priorityClassName}{"\n"}'   # high-priority
kubectl -n prio get pods \
  -o custom-columns=NAME:.metadata.name,CLASS:.spec.priorityClassName,PRIORITY:.spec.priority
# web-app-xxxxxxxxx-abcde   high-priority   899999
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: 최댓값은 `system-*` 를 빼고 구한다. `kubectl create priorityclass <name> --value=<n>`. Deployment 에는 `spec.template.spec.priorityClassName` 으로 넣는다.
- **헷갈리는 지점**: PriorityClass 는 클러스터 범위라 `-n` 이 필요 없습니다. 롤아웃 직후에는 Terminating 중인 옛 파드가 `<none>` 으로 잠깐 보일 수 있으니 새 파드를 확인합니다.

## 참고 문서

- 검색어: `pod priority preemption`
- https://kubernetes.io/docs/concepts/scheduling-eviction/pod-priority-preemption/
- 비슷한 문제: [F-q05 Create a PriorityClass relative to existing ones](../../mock_exam_f/q05_priorityclass_derived_value/question.md) — 함정 클래스(globalDefault, 이름순 마지막)가 더 많은 변형

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md)
