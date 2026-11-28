# q16 — Back up CoreDNS config and add a second cluster domain

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Services & Networking (20%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

처음 실행할 때 지금의 Corefile을 `~/.sa16-Corefile` 에 보관하고, 이전 실습이 남긴 `custom-domain` 이 있으면 원래대로 돌린다. `cleanup.sh` 는 보관한 Corefile로 되돌리고 CoreDNS를 재시작한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q16_coredns_custom_domain
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Change the cluster DNS configuration.

1. Save the current CoreDNS configuration as YAML to `/opt/course/16/coredns_backup.yaml` so it can be restored quickly.
2. Make `SERVICE.NAMESPACE.custom-domain` resolve exactly like `SERVICE.NAMESPACE.cluster.local`, in addition to it.
3. From a `busybox:1` Pod, both `nslookup kubernetes.default.svc.cluster.local` and `nslookup kubernetes.default.svc.custom-domain` must return an IP.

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

[↑ 문항 목록](../README.md) · [← q15](../q15_networkpolicy_backend_egress/question.md) · [q17 →](../q17_crictl_container_info/question.md)
