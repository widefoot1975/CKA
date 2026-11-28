# p3 — Move new Services to a different Service CIDR

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Services & Networking (20%) |
| Points | — (Preview, not scored) |
| Host | `controlplane` (root) |
| Target time | 8 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

**클러스터 전체 설정을 바꾸는 문제입니다.** Killercoda 세션은 버려도 되므로, 꼬이면 새 세션을 여는 것이 가장 빠릅니다. `controlplane` 에서 root로 실행하며, 처음 실행할 때 `kube-apiserver.yaml`·`kube-controller-manager.yaml` 원본을 `/root/sa-p3-backup` 에 보관한다. `cleanup.sh` 는 기본 ServiceCIDR `kubernetes` 를 지우지 않았을 때만 플래그와 ServiceCIDR을 원래대로 돌린다. 지웠다면(Terminating 상태) 새 범위를 그대로 두고 상태만 알려 준다. 그 상태에서 옛 범위로 되돌리면 Service에 IP를 줄 범위가 없어진다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/p3_change_service_cidr
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # controlplane 에서
bash cleanup.sh    # 실습 후 정리
```

## Task

Work in Namespace `default` on the control plane `controlplane`.

1. Create Pod `check-ip` with image `httpd:2-alpine`.
2. Expose it on port 80 as ClusterIP Service `check-ip-service` and note its IP.
3. Change the cluster Service CIDR to `11.96.0.0/12`.
4. Create a second Service `check-ip-service2` for the same Pod; it must receive an IP from the new range.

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

[↑ 문항 목록](../README.md) · [← p2](../p2_kube_proxy_iptables/question.md)
