# p1 — Collect etcd TLS settings from its static pod

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | — (Preview, not scored) |
| Host | `controlplane` (root) |
| Target time | 5 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`controlplane` 에서 root로 답안 디렉터리 `/opt/course/p1` 만 만든다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/p1_etcd_information
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # controlplane 에서
bash cleanup.sh    # 실습 후 정리
```

## Task

Gather facts about the etcd instance running on `controlplane` and write them to `/opt/course/p1/etcd-info.txt`.

1. The location of the etcd server private key.
2. The expiry date of the etcd server certificate.
3. Whether client certificate authentication is enabled.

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

[↑ 문항 목록](../README.md) · [← q17](../q17_crictl_container_info/question.md) · [p2 →](../p2_kube_proxy_iptables/question.md)
