# q05 — Replace a custom autoscaler with an HPA in Kustomize overlays

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Workloads & Scheduling (15%) |
| Host | `ssh cka5774` |
| Target time | 10 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka5774` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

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

<!-- One row per attempt. Score = points earned. The first row is the simulator session itself; later rows are reviews. -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← q04](../q04_qos_eviction_order/question.md) · [q06 →](../q06_pv_pvc_deployment/question.md)
