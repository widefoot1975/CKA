# p2 — Trace the iptables rules kube-proxy creates for a Service

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (Preview 문항) |
| Domain | Services & Networking (20%) |
| Host | `ssh cka3962` |
| Target time | 6 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka3962` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Verify that kube-proxy programs the node correctly. Work in Namespace `project-hamster`.

1. Create Pod `p2-pod` with image `nginx:1-alpine`.
2. Create ClusterIP Service `p2-service` exposing the Pod on port 3000 to target port 80.
3. Write the iptables rules on node `cka3962` that belong to `p2-service` into `/opt/course/p2/iptables.txt`.
4. Delete the Service and confirm those rules disappear.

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

[↑ 문항 목록](../README.md) · [← p1](../p1_etcd_information/question.md) · [p3 →](../p3_change_service_cidr/question.md)
