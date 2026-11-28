# q02 — Install an operator with Helm and create its custom resource

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Host | `ssh cka7968` |
| Target time | 8 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka7968` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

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

<!-- One row per attempt. Score = points earned. The first row is the simulator session itself; later rows are reviews. -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [← q01](../q01_kubeconfig_contexts/question.md) · [q03 →](../q03_scale_statefulset/question.md)
