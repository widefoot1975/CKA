# q17 — Inspect a pod's container on the node with crictl

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Troubleshooting (30%) |
| Host | `ssh cka2556` |
| Target time | 6 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka2556` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Worker nodes are reachable from `cka2556` via `ssh cka2556-node1` and `ssh cka2556-node2`.

1. In Namespace `project-tiger`, create Pod `tigers-reunite` (image `httpd:2-alpine`) with labels `pod=container` and `container=pod`.
2. Find the node the Pod is scheduled on, log in to it and locate the Pod's container with `crictl`.
3. Write the container ID and its `info.runtimeType` to `/opt/course/17/pod-container.txt` on `cka2556`.
4. Write the container's logs to `/opt/course/17/pod-container.log` on `cka2556`.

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

[↑ 문항 목록](../README.md) · [← q16](../q16_coredns_custom_domain/question.md) · [p1 →](../p1_etcd_information/question.md)
