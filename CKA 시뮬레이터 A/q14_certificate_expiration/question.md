# q14 — Check API server certificate expiry and prepare its renewal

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

Inspect the cluster certificates on the control plane node.

1. Using openssl (or cfssl), find the expiry date of the kube-apiserver serving certificate and write it to `/opt/course/14/expiration`.
2. Confirm the same date with the kubeadm command that lists certificate expirations.
3. Write the kubeadm command that renews only the kube-apiserver certificate to `/opt/course/14/kubeadm-renew-certs.sh`.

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

[↑ 문항 목록](../README.md) · [← q13](../q13_gateway_httproute_migration/question.md) · [q15 →](../q15_networkpolicy_backend_egress/question.md)
