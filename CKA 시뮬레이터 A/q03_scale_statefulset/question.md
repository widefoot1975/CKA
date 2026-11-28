# q03 — Scale down the workload that owns two pods

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Workloads & Scheduling (15%) |
| Points | 3 |
| Host | `controlplane` |
| Target time | 3 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-h800` 에 StatefulSet `o3db`(레플리카 2)와 헤드리스 Service, 그리고 이름이 비슷한 Deployment `o3-api` 하나를 만든다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q03_scale_statefulset
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Namespace `project-h800` contains two Pods whose names start with `o3db-`.

1. Find out which controller manages these Pods.
2. Reduce it to a single replica to save resources.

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

[↑ 문항 목록](../README.md) · [← q02](../q02_helm_operator_crd/question.md) · [q04 →](../q04_qos_eviction_order/question.md)
