# q08 — Bring an outdated node to the control plane version and join it

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Host | `ssh cka3962` |
| Target time | 10 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka3962` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Node `cka3962-node1` runs an older Kubernetes version and has not joined the cluster yet. You can reach it with `ssh cka3962-node1` from `cka3962`.

1. Upgrade the Kubernetes packages on the node to exactly the version the control plane runs.
2. Join the node to the cluster with kubeadm.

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

[↑ 문항 목록](../README.md) · [← q07](../q07_resource_usage_scripts/question.md) · [q09 →](../q09_query_api_from_pod/question.md)
