# q12 — Deployment that places at most one pod per worker node

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Workloads & Scheduling (15%) |
| Host | `ssh cka2556` |
| Target time | 7 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka2556` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Work in Namespace `project-tiger`. There are two worker nodes.

1. Create Deployment `deploy-important` with 3 replicas; the Deployment and its Pods carry the label `id=very-important`.
2. The Pod has two containers: `container1` (image `nginx:1-alpine`) and `container2` (image `google/pause`).
3. At most one Pod of this Deployment may run per worker node; use `topologyKey: kubernetes.io/hostname`. With two workers, the third replica is expected to stay Pending.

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

[↑ 문항 목록](../README.md) · [← q11](../q11_daemonset_all_nodes/question.md) · [q13 →](../q13_gateway_httproute_migration/question.md)
