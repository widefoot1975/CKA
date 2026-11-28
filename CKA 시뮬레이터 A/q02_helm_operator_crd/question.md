# q02 — Install an operator with Helm and create its custom resource

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 7 |
| Host | `controlplane` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `controlplane` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

`helm` 이 없으면 설치한다. MinIO 차트 저장소(`minio`)를 등록하고, 이전 실습의 릴리스와 namespace `minio` 를 지운 뒤 `/opt/course/2/minio-tenant.yaml` 에 `features` 블록만 있는 Tenant 매니페스트를 둔다. MinIO 자체가 정상 동작할 필요는 없다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/CKA%20%EC%8B%9C%EB%AE%AC%EB%A0%88%EC%9D%B4%ED%84%B0%20A/q02_helm_operator_crd
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

## Task

Deploy the MinIO Operator with Helm and then create a MinIO `Tenant` object.

1. Create the Namespace `minio`.
2. Install the chart `minio/operator` into that Namespace with the release name `minio-operator`.
3. Edit the manifest `/opt/course/2/minio-tenant.yaml` so that the Tenant has `enableSFTP: true` under `features`.
4. Create the Tenant from that manifest. (MinIO itself does not have to become healthy.)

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

[↑ 문항 목록](../README.md) · [← q01](../q01_kubeconfig_contexts/question.md) · [q03 →](../q03_scale_statefulset/question.md)
