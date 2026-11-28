# q15 — Restrict a backend to two database ports with an egress policy

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Services & Networking (20%) |
| Host | `ssh cka7968` |
| Target time | 7 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka7968` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

A compromised backend Pod was used to reach the whole cluster. In Namespace `project-snake`, the Pods `backend-*`, `db1-*`, `db2-*` and `vault-*` carry an `app` label matching their name prefix and all run plain nginx.

1. Create NetworkPolicy `np-backend` that selects the backend Pods by their `app` label.
2. Allow backend Pods outgoing traffic only to `db1` Pods on TCP 1111 and to `db2` Pods on TCP 2222.
3. Everything else from backend, for example to `vault` Pods on 3333, must be blocked. Test with `kubectl exec <pod> -- curl <podIP>:<port>`.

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

[↑ 문항 목록](../README.md) · [← q14](../q14_certificate_expiration/question.md) · [q16 →](../q16_coredns_custom_domain/question.md)
