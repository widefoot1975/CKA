# p3 — Move new Services to a different Service CIDR

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (Preview 문항) |
| Domain | Services & Networking (20%) |
| Host | `ssh cka9412` |
| Target time | 8 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka9412` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Work in Namespace `default` on the control plane `cka9412`.

1. Create Pod `check-ip` with image `httpd:2-alpine`.
2. Expose it on port 80 as ClusterIP Service `check-ip-service` and note its IP.
3. Change the cluster Service CIDR to `11.96.0.0/12`.
4. Create a second Service `check-ip-service2` for the same Pod; it must receive an IP from the new range.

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

[↑ 문항 목록](../README.md) · [← p2](../p2_kube_proxy_iptables/question.md)
