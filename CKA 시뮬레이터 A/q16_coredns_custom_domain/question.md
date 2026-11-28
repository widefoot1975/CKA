# q16 — Back up CoreDNS config and add a second cluster domain

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Services & Networking (20%) |
| Host | `ssh cka5774` |
| Target time | 7 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka5774` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Change the cluster DNS configuration.

1. Save the current CoreDNS configuration as YAML to `/opt/course/16/coredns_backup.yaml` so it can be restored quickly.
2. Make `SERVICE.NAMESPACE.custom-domain` resolve exactly like `SERVICE.NAMESPACE.cluster.local`, in addition to it.
3. From a `busybox:1` Pod, both `nslookup kubernetes.default.svc.cluster.local` and `nslookup kubernetes.default.svc.custom-domain` must return an IP.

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

[↑ 문항 목록](../README.md) · [← q15](../q15_networkpolicy_backend_egress/question.md) · [q17 →](../q17_crictl_container_info/question.md)
