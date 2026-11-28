# q02 — Install an operator with Helm and create its custom resource · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Deploy the MinIO Operator with Helm and then create a MinIO `Tenant` object.
>
> 1. Create the Namespace `minio`.
> 2. Install the chart `minio/operator` into that Namespace with the release name `minio-operator`.
> 3. Edit the manifest `/opt/course/2/minio-tenant.yaml` so that the Tenant has `enableSFTP: true` under `features`.
> 4. Create the Tenant from that manifest. (MinIO itself does not have to become healthy.)

**해석**

Helm으로 MinIO Operator를 배포한 다음 MinIO `Tenant` 커스텀 리소스를 만든다.

1. Namespace `minio` 를 만든다.
2. 차트 `minio/operator` 를 릴리스 이름 `minio-operator` 로 그 Namespace에 설치한다.
3. `/opt/course/2/minio-tenant.yaml` 을 고쳐 Tenant의 `features` 아래에 `enableSFTP: true` 를 넣는다.
4. 그 매니페스트로 Tenant를 생성한다. (MinIO가 실제로 정상 동작할 필요는 없다.)

## 모범 풀이

```bash
kubectl create namespace minio

helm repo list                      # minio 저장소가 이미 등록돼 있는지 확인
helm search repo minio/operator
helm -n minio install minio-operator minio/operator
helm -n minio list                  # STATUS deployed

kubectl get crd | grep -i tenant    # 차트가 tenants.minio.min.io CRD 를 설치했는지
```

```yaml
# /opt/course/2/minio-tenant.yaml (일부)
spec:
  features:
    bucketDNS: false
    enableSFTP: true     # 추가
```

```bash
kubectl apply -f /opt/course/2/minio-tenant.yaml
kubectl -n minio get tenant
```

순서가 중요합니다. **CRD는 operator 차트가 설치하므로, 차트보다 Tenant를 먼저 만들면 `no matches for kind "Tenant"` 오류가 납니다.**
`features` 블록이 이미 있으면 그 아래에 한 줄만 추가하고, 들여쓰기를 형제 키와 맞춥니다.

## 검증

```bash
helm -n minio status minio-operator
kubectl -n minio get tenant -o yaml | grep -A3 features
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: CRD가 먼저 있어야 CR을 만들 수 있다. `helm install <release> <chart> -n <ns>` 인자 순서(릴리스 → 차트)를 헷갈리지 말 것.

## 참고 문서

- https://helm.sh/docs/helm/helm_install/
- https://kubernetes.io/docs/concepts/extend-kubernetes/api-extension/custom-resources/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q03 →](../q03_scale_statefulset/question.md)
