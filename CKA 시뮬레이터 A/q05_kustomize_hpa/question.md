# q05 — Replace a custom autoscaler with an HPA in Kustomize overlays

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Workloads & Scheduling (15%) |
| Points | 8 |
| Host | `controlplane` |
| Target time | 8 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`/opt/course/5/api-gateway` 에 `base` 와 `staging`·`prod` overlay를 만들고 두 overlay를 클러스터에 적용해 둔다. 각 overlay는 ConfigMap `horizontal-scaling-config` 의 값을 패치한다. HPA가 실제로 스케일하려면 metrics-server가 있어야 하지만 문제 채점에는 필요 없다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q05_kustomize_hpa
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

The application `api-gateway` is managed with Kustomize under `/opt/course/5/api-gateway` (a `base` plus `staging` and `prod` overlays) and is deployed with `kubectl kustomize <overlay> | kubectl apply -f -`. It used a ConfigMap-driven external autoscaler that must be replaced by a HorizontalPodAutoscaler.

1. Remove the ConfigMap `horizontal-scaling-config` from the configuration entirely (base and overlays) and from the cluster.
2. Add an HPA named `api-gateway` targeting Deployment `api-gateway` with 2–4 replicas, scaling at 50% average CPU utilisation.
3. In the `prod` overlay, the HPA maximum must be 6 replicas.
4. Apply both overlays so the cluster reflects the changes.

## My attempt

```bash

```

## Record

<!-- One row per attempt. Score = points earned (0 … Points). The first row is the mock exam itself; later rows are reviews. -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← q04](../q04_qos_eviction_order/question.md) · [q06 →](../q06_pv_pvc_deployment/question.md)
