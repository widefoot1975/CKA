# q06 — Bring a stopped kubelet back on the control plane

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 B |
| Domain | Troubleshooting (30%) |
| Points | 7 |
| Host | `controlplane` (root) |
| Target time | 9 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`controlplane` 의 kubelet을 일부러 망가뜨린다. systemd drop-in(`10-kubeadm.conf`)의 실행 파일 경로를 없는 경로로 바꾸고 kubelet을 멈춘다. 원본은 `/root/sb06-backup` 에 보관하며 `cleanup.sh` 가 되돌린다. kubelet이 멈춰도 API 서버 컨테이너는 계속 돌기 때문에 `kubectl` 은 동작하고, 1분쯤 지나면 노드가 NotReady가 된다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20B/q06_fix_kubelet_service
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

The kubelet on node `controlplane` is not running and the node is NotReady.

1. Find out why the kubelet does not start and fix it.
2. Confirm that `controlplane` is `Ready` again.
3. Create Pod `success` (image `nginx:1-alpine`) in Namespace `default` and make sure it runs.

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

[↑ 문항 목록](../README.md) · [← q05](../q05_kubectl_sorting_scripts/question.md) · [q07 →](../q07_etcd_version_snapshot/question.md)
