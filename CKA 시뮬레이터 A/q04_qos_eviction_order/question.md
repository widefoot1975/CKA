# q04 — Identify the pods evicted first under resource pressure

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Workloads & Scheduling (15%) |
| Points | 5 |
| Host | `controlplane` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-c13` 에 리소스 설정이 서로 다른 Deployment 다섯 개를 만든다. requests·limits 가 같은 것, 다른 것, 아예 없는 것이 섞여 있다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q04_qos_eviction_order
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Look at all Pods in Namespace `project-c13`.

1. Determine which Pods would most likely be killed first if a node ran out of CPU or memory.
2. Write the names of those Pods to `/opt/course/4/pods-terminated-first.txt`, one per line.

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

[↑ 문항 목록](../README.md) · [← q03](../q03_scale_statefulset/question.md) · [q05 →](../q05_kustomize_hpa/question.md)
