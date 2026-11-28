# p3 — Move new Services to a different Service CIDR · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work in Namespace `default` on the control plane `controlplane`.
>
> 1. Create Pod `check-ip` with image `httpd:2-alpine`.
> 2. Expose it on port 80 as ClusterIP Service `check-ip-service` and note its IP.
> 3. Change the cluster Service CIDR to `11.96.0.0/12`.
> 4. Create a second Service `check-ip-service2` for the same Pod; it must receive an IP from the new range.

**해석**

컨트롤 플레인 `controlplane` 의 Namespace `default` 에서 작업한다.

1. 이미지 `httpd:2-alpine` 으로 Pod `check-ip` 를 만든다.
2. 포트 80의 ClusterIP Service `check-ip-service` 로 노출하고 IP를 기록한다.
3. 클러스터 Service CIDR을 `11.96.0.0/12` 로 바꾼다.
4. 같은 Pod를 가리키는 두 번째 Service `check-ip-service2` 를 만들고, 새 범위의 IP를 받아야 한다.

## 모범 풀이

```bash
kubectl run check-ip --image=httpd:2-alpine
kubectl expose pod check-ip --name=check-ip-service --port=80
kubectl get svc check-ip-service           # 10.96.x.x

sudo -i
vim /etc/kubernetes/manifests/kube-apiserver.yaml
#   - --service-cluster-ip-range=11.96.0.0/12
vim /etc/kubernetes/manifests/kube-controller-manager.yaml
#   - --service-cluster-ip-range=11.96.0.0/12
watch crictl ps        # 두 static pod 가 새로 뜰 때까지 대기
```

1.33부터 Service IP 범위는 `ServiceCIDR` 오브젝트가 결정합니다. 플래그를 바꿔도 기존 기본 오브젝트(`kubernetes`, 10.96.0.0/12)는 그대로 남으므로
새 범위 오브젝트를 만들고, 옛 오브젝트를 지워 더 이상 할당되지 않게 합니다.

```yaml
apiVersion: networking.k8s.io/v1
kind: ServiceCIDR
metadata:
  name: new-range
spec:
  cidrs: ["11.96.0.0/12"]
```

```bash
kubectl get servicecidr
kubectl delete servicecidr kubernetes --wait=false   # 사용 중인 IP가 있어 Terminating 으로 남는다 — 정상, 새 할당만 멈춘다
kubectl expose pod check-ip --name=check-ip-service2 --port=80
```

**기존 Service의 IP는 바뀌지 않습니다.** 새 범위는 이후에 만드는 Service에만 적용됩니다.

## 검증

```bash
kubectl get svc check-ip-service check-ip-service2      # 두 번째가 11.96.x.x
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Service CIDR 은 kube-apiserver·kube-controller-manager 둘 다 바꾼다. 최신 버전은 ServiceCIDR API도 확인.

## 참고 문서

- https://kubernetes.io/docs/tasks/network/extend-service-ip-ranges/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md)
