# q13 — Migrate Ingress rules to an HTTPRoute with header matching

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Services & Networking (20%) |
| Host | `ssh cka7968` |
| Target time | 10 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka7968` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Project r500 is moving from an Ingress to the Gateway API. The old Ingress manifest is at `/opt/course/13/ingress.yaml`. A Gateway already exists in Namespace `project-r500` and is reachable at `http://r500.gateway:30080`.

1. Create HTTPRoute `traffic-director` in `project-r500`, attached to the existing Gateway, that reproduces the routes of the old Ingress.
2. Add path `/auto`: requests whose `User-Agent` header is exactly `mobile` go to the mobile backend, all other requests go to the desktop backend.
3. Confirm with `curl r500.gateway:30080/desktop`, `/mobile`, `/auto -H "User-Agent: mobile"` and plain `/auto`.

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

[↑ 문항 목록](../README.md) · [← q12](../q12_deployment_one_per_node/question.md) · [q14 →](../q14_certificate_expiration/question.md)
