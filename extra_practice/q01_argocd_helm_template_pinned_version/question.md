# x01 — Render a pinned Argo CD chart without CRDs, then install it

| Item | Value |
|---|---|
| Exam | extra_practice |
| Domain | Cluster Architecture, Installation & Configuration (25%) |
| Points | 7 |
| Host | `ssh k8s-c1` |
| Target time | 7 min |

## Setup — 사전 환경 설정

문제를 풀기 전에 `k8s-c1` 에서 아래 스크립트로 환경을 만든다. 여러 번 실행해도 안전하다.

**실행** · 스크립트: **[setup.sh](setup.sh)** / **[cleanup.sh](cleanup.sh)**

<details><summary>노드에 저장소가 없을 때 — 스크립트 두 개 내려받기</summary>

```bash
B=https://raw.githubusercontent.com/widefoot1975/CKA/main/extra_practice/q01_argocd_helm_template_pinned_version
curl -fsSLO $B/setup.sh && curl -fsSLO $B/cleanup.sh
```

</details>

```bash
bash setup.sh      # 환경 만들기
bash cleanup.sh    # 실습 후 정리
```

`k8s-c1` 에 `helm` 이 설치되어 있고 인터넷에 연결되어 있어야 한다. 차트 7.7.3 의 appVersion(v2.13.0)과 같은 태그의
Argo CD CRD 세 개(`applications`, `applicationsets`, `appprojects` `.argoproj.io`)를 Helm 밖에서
`kubectl apply --server-side` 로 설치하고, 저장소 `argo`·릴리스 `argocd`·네임스페이스 `argocd` 는 지운 상태로 시작한다.
`cleanup.sh` 는 릴리스와 CRD 까지 지운다.

## Task

Argo CD must be installed in the cluster with Helm. Its CustomResourceDefinitions are
already present and must not be installed or managed by the chart.

1. Add the Argo CD Helm chart repository `https://argoproj.github.io/argo-helm` to Helm
   with the name `argo`.
2. Generate a Helm template of the chart `argo/argo-cd` version `7.7.3` for the namespace
   `argocd` (release name `argocd`). Configure the chart so that it does **not** install
   CRDs. Save the generated manifest to `/opt/course/x01/argocd-helm.yaml`.
3. Install Argo CD as release `argocd` in namespace `argocd` (create the namespace) using
   the same chart version and the same configuration, so that no CRDs are installed.

## My attempt

```bash

```

## Record

<!-- One row per attempt. Score = points earned (0 … Points). -->

| Date | Time (min) | Score | Note |
|---|---|---|---|
|  |  |  |  |

---

Solution → **[solution.md](solution.md)**

[↑ 문항 목록](../README.md) · [x02 →](../q02_priorityclass_one_below_user_max/question.md)
