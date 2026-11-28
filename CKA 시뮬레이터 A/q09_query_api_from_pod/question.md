# q09 — Call the Kubernetes API from inside a pod with its ServiceAccount

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Host | `ssh cka9412` |
| Target time | 6 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka9412` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

ServiceAccount `secret-reader` exists in Namespace `project-swan`.

1. Create Pod `api-contact` (image `nginx:1-alpine`) in `project-swan` that runs as this ServiceAccount.
2. From inside the Pod, use `curl` against the Kubernetes API to list all Secrets.
3. Save the API response to `/opt/course/9/result.json` on `cka9412`.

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

[↑ 문항 목록](../README.md) · [← q08](../q08_upgrade_and_join_node/question.md) · [q10 →](../q10_rbac_create_only/question.md)
