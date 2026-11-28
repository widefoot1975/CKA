# q06 — Static PV, matching PVC and a Deployment that mounts it

| Item | Value |
|---|---|
| Exam | CKA 시뮬레이터 A (본 문항) |
| Domain | Storage (10%) |
| Host | `ssh cka7968` |
| Target time | 6 min |

## Setup — 사전 환경 설정

이 문항은 **killer.sh CKA Simulator A** 세션의 환경에서 풉니다. 별도 `setup.sh` 는 없습니다.
작업 전에 반드시 `ssh cka7968` 로 지정 호스트에 들어가고, 끝나면 `exit` 로 베이스 터미널에 돌아옵니다.

## Task

Provision storage manually and use it from a Deployment.

1. Create PersistentVolume `safari-pv`: 2Gi, `ReadWriteOnce`, hostPath `/Volumes/Data`, no storageClassName.
2. Create PersistentVolumeClaim `safari-pvc` in Namespace `project-t230`: request 2Gi, `ReadWriteOnce`, no storageClassName. It must bind to `safari-pv`.
3. Create Deployment `safari` in `project-t230` with image `httpd:2-alpine` that mounts the claim at `/tmp/safari-data`.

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

[↑ 문항 목록](../README.md) · [← q05](../q05_kustomize_hpa/question.md) · [q07 →](../q07_resource_usage_scripts/question.md)
