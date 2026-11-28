# q06 — Static PV, matching PVC and a Deployment that mounts it

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Storage (10%) |
| Points | 6 |
| Host | `controlplane` |
| Target time | 6 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

namespace `project-t230` 를 새로 만들고 이전 실습의 PV `safari-pv` 를 지운다. 클러스터에 default StorageClass가 있으면 풀이의 주의 문단을 참고한다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q06_pv_pvc_deployment
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Provision storage manually and use it from a Deployment.

1. Create PersistentVolume `safari-pv`: 2Gi, `ReadWriteOnce`, hostPath `/Volumes/Data`, no storageClassName.
2. Create PersistentVolumeClaim `safari-pvc` in Namespace `project-t230`: request 2Gi, `ReadWriteOnce`, no storageClassName. It must bind to `safari-pv`.
3. Create Deployment `safari` in `project-t230` with image `httpd:2-alpine` that mounts the claim at `/tmp/safari-data`.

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

[↑ 문항 목록](../README.md) · [← q05](../q05_kustomize_hpa/question.md) · [q07 →](../q07_resource_usage_scripts/question.md)
