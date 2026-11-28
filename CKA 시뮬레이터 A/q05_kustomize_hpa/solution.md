# q05 — Replace a custom autoscaler with an HPA in Kustomize overlays · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> The application `api-gateway` is managed with Kustomize under `/opt/course/5/api-gateway` (a `base` plus `staging` and `prod` overlays) and is deployed with `kubectl kustomize <overlay> | kubectl apply -f -`. It used a ConfigMap-driven external autoscaler that must be replaced by a HorizontalPodAutoscaler.
>
> 1. Remove the ConfigMap `horizontal-scaling-config` from the configuration entirely (base and overlays) and from the cluster.
> 2. Add an HPA named `api-gateway` targeting Deployment `api-gateway` with 2–4 replicas, scaling at 50% average CPU utilisation.
> 3. In the `prod` overlay, the HPA maximum must be 6 replicas.
> 4. Apply both overlays so the cluster reflects the changes.

**해석**

애플리케이션 `api-gateway` 는 `/opt/course/5/api-gateway` 의 Kustomize 구성(`base` + `staging`·`prod` overlay)으로 관리되고 `kubectl kustomize <overlay> | kubectl apply -f -` 로 배포된다. ConfigMap 기반 외부 오토스케일러를 HPA로 바꿔야 한다.

1. ConfigMap `horizontal-scaling-config` 를 구성(base와 overlay 모두)과 클러스터에서 완전히 없앤다.
2. Deployment `api-gateway` 를 대상으로 레플리카 2~4개, 평균 CPU 사용률 50%에서 스케일하는 HPA `api-gateway` 를 추가한다.
3. `prod` overlay에서는 HPA 최대 레플리카가 6이어야 한다.
4. 두 overlay를 모두 적용해 클러스터에 반영한다.

## 모범 풀이

```bash
cd /opt/course/5/api-gateway
ls base staging prod
kubectl kustomize staging      # 먼저 지금 무엇이 렌더링되는지 본다
grep -rn horizontal-scaling .  # ConfigMap 이 정의·패치된 곳을 모두 찾는다
```

1. `base` 의 ConfigMap 정의를 지우고, overlay에 그 ConfigMap을 패치하는 부분도 지웁니다.
   **overlay 패치만 남기면 `no resource matches strategic merge patch` 로 빌드가 실패합니다.**
2. `base/hpa.yaml` 을 추가하고 `base/kustomization.yaml` 의 `resources` 에 넣습니다.

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api-gateway
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: api-gateway
  minReplicas: 2
  maxReplicas: 4
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: 50
```

3. `prod` overlay에 패치를 추가합니다 (`prod/kustomization.yaml` 의 `patches` 에 등록).

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api-gateway
spec:
  maxReplicas: 6
```

4. 적용하고, **Kustomize는 지운 리소스를 클러스터에서 지워 주지 않으므로** ConfigMap은 직접 삭제합니다.

```bash
kubectl kustomize staging | kubectl apply -f -
kubectl kustomize prod    | kubectl apply -f -
kubectl -n api-gateway-staging delete cm horizontal-scaling-config
kubectl -n api-gateway-prod    delete cm horizontal-scaling-config
```

## 검증

```bash
kubectl kustomize prod | grep -A12 HorizontalPodAutoscaler
kubectl get hpa -A | grep api-gateway          # staging 2/4, prod 2/6
kubectl get cm -A | grep horizontal-scaling    # 출력 없음
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `kubectl apply` 는 매니페스트에서 사라진 리소스를 지우지 않는다(prune 없이는). overlay 패치는 base에 대상이 있어야 한다.

## 참고 문서

- https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/
- https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale-walkthrough/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q06 →](../q06_pv_pvc_deployment/question.md)
