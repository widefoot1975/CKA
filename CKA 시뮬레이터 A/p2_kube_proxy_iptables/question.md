# p2 — Trace the iptables rules kube-proxy creates for a Service

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Services & Networking (20%) |
| Points | — (Preview, not scored) |
| Host | `controlplane` (root) |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`controlplane` 에서 root로 실행한다. namespace `project-hamster` 를 만들고(있으면 그대로) 이전 실습의 `p2-pod`·`p2-service` 만 지운다. kube-proxy가 iptables 모드인지도 출력한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/p2_kube_proxy_iptables
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # controlplane 에서
bash cleanup.sh    # 실습 후 정리
```

## Task

Verify that kube-proxy programs the node correctly. Work in Namespace `project-hamster`.

1. Create Pod `p2-pod` with image `nginx:1-alpine`.
2. Create ClusterIP Service `p2-service` exposing the Pod on port 3000 to target port 80.
3. Write the iptables rules on node `controlplane` that belong to `p2-service` into `/opt/course/p2/iptables.txt`.
4. Delete the Service and confirm those rules disappear.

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

[↑ 문항 목록](../README.md) · [← p1](../p1_etcd_information/question.md) · [p3 →](../p3_change_service_cidr/question.md)
