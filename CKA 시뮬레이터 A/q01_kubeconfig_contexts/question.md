# q01 — Extract information from a kubeconfig file

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Host | `ssh cka9412` |
| Target time | 4 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka9412` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

A kubeconfig file is stored at `/opt/course/1/kubeconfig`. Read it and save the following.

1. Save every context name defined in it to `/opt/course/1/contexts`, one name per line.
2. Save the name of the active (current) context to `/opt/course/1/current-context`.
3. Save the client certificate of user `account-0027`, base64-decoded (PEM text), to `/opt/course/1/cert`.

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

[↑ 문항 목록](../README.md) · [q02 →](../q02_helm_operator_crd/question.md)
