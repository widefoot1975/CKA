# x01 — Render a pinned Argo CD chart without CRDs, then install it · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Argo CD must be installed in the cluster with Helm. Its CustomResourceDefinitions are
> already present and must not be installed or managed by the chart.
>
> 1. Add the Argo CD Helm chart repository `https://argoproj.github.io/argo-helm` to Helm
>    with the name `argo`.
> 2. Generate a Helm template of the chart `argo/argo-cd` version `7.7.3` for the namespace
>    `argocd` (release name `argocd`). Configure the chart so that it does **not** install
>    CRDs. Save the generated manifest to `/opt/course/x01/argocd-helm.yaml`.
> 3. Install Argo CD as release `argocd` in namespace `argocd` (create the namespace) using
>    the same chart version and the same configuration, so that no CRDs are installed.

**해석**

Argo CD 를 Helm 으로 클러스터에 설치해야 한다. CRD 는 이미 클러스터에 있으므로 차트가 설치하거나 관리하면 안 된다.

1. Argo CD Helm 차트 저장소 `https://argoproj.github.io/argo-helm` 을 `argo` 라는 이름으로 Helm 에 추가한다.
2. 차트 `argo/argo-cd` 버전 `7.7.3` 을 네임스페이스 `argocd`(릴리스 이름 `argocd`)용으로 `helm template` 해서
   매니페스트를 만든다. CRD 를 설치하지 **않도록** 차트를 설정하고, 결과를 `/opt/course/x01/argocd-helm.yaml` 에 저장한다.
3. 같은 차트 버전과 같은 설정으로 릴리스 `argocd` 를 네임스페이스 `argocd` 에 설치한다(네임스페이스도 생성). CRD 는 설치되지 않아야 한다.

## 모범 풀이

**1) 저장소 추가**

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm repo update
helm search repo argo/argo-cd --versions | grep 7.7.3
# argo/argo-cd   7.7.3   v2.13.0   A Helm chart for Argo CD, ...
```

문제에 URL 이 주어지지 않으면 시험 중 열람할 수 있는 `helm.sh/docs` 에서는 찾을 수 없습니다.
이 URL 하나는 외워 둡니다: **`https://argoproj.github.io/argo-helm`**.

**2) CRD 를 끄는 값 확인 → 템플릿 생성**

```bash
helm show values argo/argo-cd --version 7.7.3 | grep -A4 '^crds:'
# crds:
#   # -- Install and upgrade CRDs
#   install: true          ← 이 값을 false 로
#   # -- Keep CRDs on chart uninstall
#   keep: true

helm template argocd argo/argo-cd --version 7.7.3 -n argocd \
  --set crds.install=false > /opt/course/x01/argocd-helm.yaml
```

**3) 설치 — 같은 버전, 같은 값**

```bash
helm install argocd argo/argo-cd --version 7.7.3 -n argocd --create-namespace \
  --set crds.install=false
```

**핵심 — 이 차트에서는 `--skip-crds` 가 아니라 `crds.install=false` 입니다.**

| 차트 안의 CRD 위치 | Helm 의 처리 | 끄는 방법 |
|---|---|---|
| `crds/` 디렉터리 | `helm install` 때 템플릿보다 먼저 한 번만 설치. `helm template` 에는 기본으로 안 나옴 | `--skip-crds` 플래그 |
| `templates/` 안의 조건부 템플릿 | 다른 리소스처럼 렌더링되어 릴리스에 포함 | 차트가 제공하는 값 |

argo-cd 7.7.3 차트는 CRD 를 `templates/crds/crd-application.yaml` · `crd-applicationset.yaml` · `crd-project.yaml`
에 두고 파일 첫 줄을 `{{- if .Values.crds.install }}` 로 감쌉니다(차트 tgz 를 풀어 확인함). 그래서

- `--skip-crds` 를 줘도 CRD 가 그대로 렌더링·설치됩니다. 효과가 없습니다.
- `--set crds.install=false` 를 줘야 CRD 세 개가 출력과 릴리스에서 빠집니다.
- `--include-crds` 는 `crds/` 디렉터리용 플래그라 이 차트에서는 결과가 같습니다. 붙이지 않아도 됩니다.

**"설치"를 템플릿 파일로 하라고 하면** — 문제 문구가 "저장한 매니페스트로 설치하라"였다면 아래처럼 합니다.
`helm template` 출력에는 Namespace 오브젝트가 없으므로 네임스페이스를 먼저 만듭니다.

```bash
kubectl create ns argocd
kubectl apply -n argocd --server-side -f /opt/course/x01/argocd-helm.yaml
```

이 경우 `helm list` 에는 릴리스가 보이지 않습니다. 문제가 "Helm 으로 설치"인지 "파일로 설치"인지 문구를 보고 고릅니다.
릴리스 이름이 주어졌다면 `helm install` 입니다.

**값을 빼먹으면 생기는 일** — CRD 가 이미 Helm 밖에서 설치되어 있으므로 Helm 이 그 CRD 를 자기 릴리스에 넣으려다
`... exists and cannot be imported into the current release: invalid ownership metadata` 로 설치가 실패합니다.

## 검증

```bash
helm repo list | grep -w argo                                              # argo  https://argoproj.github.io/argo-helm
grep -c 'kind: CustomResourceDefinition' /opt/course/x01/argocd-helm.yaml  # 0
grep -m3 'helm.sh/chart: argo-cd-' /opt/course/x01/argocd-helm.yaml        # argo-cd-7.7.3 — 버전 확인
grep -c 'namespace: argocd' /opt/course/x01/argocd-helm.yaml               # 0 보다 큼
helm list -n argocd
# NAME     NAMESPACE   REVISION   UPDATED   STATUS     CHART          APP VERSION
# argocd   argocd      1          ...       deployed   argo-cd-7.7.3  v2.13.0
helm get values argocd -n argocd                                           # crds: install: false
helm get manifest argocd -n argocd | grep -c 'kind: CustomResourceDefinition'   # 0
kubectl -n argocd get deploy,sts                                           # 모두 READY
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: argo-cd 차트는 `crds.install=false`. `template` 과 `install` 에 **같은 `--version` 과 같은 값**을 넘긴다. `-n argocd` 를 `helm template` 에도 준다(안 주면 매니페스트의 namespace 가 `default` 로 렌더링된다).
- **헷갈리는 지점**: 차트마다 CRD 값 이름이 다르다(argo-cd `crds.install`, cert-manager `crds.enabled`). 외우지 말고 `helm show values <chart> --version <v> | grep -A5 -i crd` 로 확인한다.

## 참고 문서

- 검색어: `helm template`, `custom resource definitions`
- https://helm.sh/docs/helm/helm_template/
- https://helm.sh/docs/helm/helm_repo_add/
- https://helm.sh/docs/chart_best_practices/custom_resource_definitions/
- 비슷한 문제: [F-q01 Render and install a chart without its CRDs](../../mock_exam_f/q01_helm_template_without_crds/question.md) — 최신 버전을 찾아 고정하는 변형

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md)
