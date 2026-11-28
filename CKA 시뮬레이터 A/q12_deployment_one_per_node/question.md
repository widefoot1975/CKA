# q12 — Deployment that places at most one pod per worker node

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Workloads & Scheduling (15%) |
| Points | 7 |
| Host | `controlplane` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-tiger` 를 만들고(있으면 그대로) 이전 실습의 Deployment `deploy-important` 만 지운다. Pod를 받을 수 있는 노드 수를 출력하니, 레플리카 수는 그보다 하나 많게 정한다. Killercoda 컨트롤 플레인에 taint가 없으면 그 노드도 센다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q12_deployment_one_per_node
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `project-tiger`. setup.sh prints how many nodes can take Pods.

1. Create Deployment `deploy-important` with one replica more than there are nodes that can take Pods (setup.sh prints the number); the Deployment and its Pods carry the label `id=very-important`.
2. The Pod has two containers: `container1` (image `nginx:1-alpine`) and `container2` (image `google/pause`).
3. At most one Pod of this Deployment may run per worker node; use `topologyKey: kubernetes.io/hostname`. The one extra replica is expected to stay Pending.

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

[↑ 문항 목록](../README.md) · [← q11](../q11_daemonset_all_nodes/question.md) · [q13 →](../q13_gateway_httproute_migration/question.md)
