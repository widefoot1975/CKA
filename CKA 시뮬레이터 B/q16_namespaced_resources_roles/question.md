# q16 — List namespaced resource types and find the busiest namespace

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `controlplane` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

Role 수가 서로 다른 `project-*` namespace 네 개(`project-orion`, `project-lyra`, `project-vega`, `project-draco`)를 만든다. 하나는 Role이 0개다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q16_namespaced_resources_roles
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Answer files go to `/opt/course/16` on `controlplane`.

1. Write the names of all namespaced resource types (Pod, Secret, ConfigMap, ...) to `/opt/course/16/resources.txt`.
2. Among the `project-*` Namespaces, find the one with the most Roles and write its name and Role count to `/opt/course/16/crowded-namespace.txt`.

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

[↑ 문항 목록](../README.md) · [← q15](../q15_cluster_event_logging/question.md) · [q17 →](../q17_operator_rbac_kustomize/question.md)
