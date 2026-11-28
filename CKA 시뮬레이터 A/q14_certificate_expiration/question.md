# q14 — Check API server certificate expiry and prepare its renewal

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 5 |
| Host | `ssh k8s-c1` → `ssh cp01`, then `sudo -i` |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `cp01` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`cp01` 에서 root로 답안 디렉터리 `/opt/course/14` 만 만든다. 인증서는 건드리지 않는다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q14_certificate_expiration
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
sudo bash setup.sh      # cp01 에서
sudo bash cleanup.sh    # 실습 후 정리
```

## Task

Inspect the cluster certificates on the control plane node.

1. Using openssl (or cfssl), find the expiry date of the kube-apiserver serving certificate and write it to `/opt/course/14/expiration`.
2. Confirm the same date with the kubeadm command that lists certificate expirations.
3. Write the kubeadm command that renews only the kube-apiserver certificate to `/opt/course/14/kubeadm-renew-certs.sh`.

## My attempt

```bash

```

## Record

<!-- One row per attempt. Score = points earned (0 … Points). The first row is the mock exam itself; later rows are reviews. -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← q13](../q13_gateway_httproute_migration/question.md) · [q15 →](../q15_networkpolicy_backend_egress/question.md)
