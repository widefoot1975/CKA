# q10 — ServiceAccount allowed only to create Secrets and ConfigMaps

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Host | `ssh cka3962` |
| Target time | 4 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka3962` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Work in Namespace `project-hamster`.

1. Create ServiceAccount `processor`.
2. Create a Role `processor` that allows only the `create` verb on Secrets and ConfigMaps.
3. Create a RoleBinding `processor` that grants the Role to the ServiceAccount.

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

[↑ 문항 목록](../README.md) · [← q09](../q09_query_api_from_pod/question.md) · [q11 →](../q11_daemonset_all_nodes/question.md)
