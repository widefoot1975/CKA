# q11 — DaemonSet that also runs on control plane nodes

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Workloads & Scheduling (15%) |
| Host | `ssh cka2556` |
| Target time | 5 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka2556` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Work in Namespace `project-tiger`.

1. Create DaemonSet `ds-important` (image `httpd:2-alpine`) with labels `id=ds-important` and `uuid=18426a0b-5f59-4e10-923f-c0e078e82462`.
2. Each Pod requests `10m` CPU and `10Mi` memory.
3. Pods must run on every node, control plane nodes included.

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

[↑ 문항 목록](../README.md) · [← q10](../q10_rbac_create_only/question.md) · [q12 →](../q12_deployment_one_per_node/question.md)
