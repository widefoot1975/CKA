# q02 — Static pod on the control plane exposed through a NodePort · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work on `controlplane`.
>
> 1. Create a static Pod `my-static-pod` in Namespace `default` on node `controlplane`: image `nginx:1-alpine`, requests `10m` CPU and `20Mi` memory.
> 2. Create a NodePort Service `static-pod-service` that exposes this Pod on port 80.
> 3. Check that the Service has exactly one endpoint and that `curl <controlplane InternalIP>:<nodePort>` returns the nginx page.

**해석**

`controlplane` 에서 작업한다.

1. 노드 `controlplane` 에 Namespace `default` 의 static Pod `my-static-pod` 를 만든다: 이미지 `nginx:1-alpine`, requests CPU `10m`, 메모리 `20Mi`.
2. 이 Pod를 포트 80으로 노출하는 NodePort Service `static-pod-service` 를 만든다.
3. Service의 엔드포인트가 정확히 하나인지, `curl <controlplane InternalIP>:<nodePort>` 가 nginx 페이지를 돌려주는지 확인한다.

## 모범 풀이

```bash
kubectl run my-static-pod --image=nginx:1-alpine --dry-run=client -o yaml \
  > /etc/kubernetes/manifests/my-static-pod.yaml
vim /etc/kubernetes/manifests/my-static-pod.yaml
```

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: my-static-pod
  labels:
    run: my-static-pod
spec:
  containers:
  - name: my-static-pod
    image: nginx:1-alpine
    resources:
      requests:
        cpu: 10m
        memory: 20Mi
```

kubelet이 manifest를 읽으면 미러 Pod `my-static-pod-controlplane` 이 생깁니다(노드 이름이 접미사로 붙음).

```bash
kubectl get pod my-static-pod-controlplane --show-labels
kubectl expose pod my-static-pod-controlplane --name=static-pod-service --type=NodePort --port=80
```

`expose` 는 Pod 라벨(`run=my-static-pod`)을 selector로 씁니다. 미러 Pod는 kubectl로 지울 수 없으니 고칠 때는 manifest 파일을 고칩니다.

## 검증

```bash
kubectl get endpointslice -l kubernetes.io/service-name=static-pod-service
NP=$(kubectl get svc static-pod-service -o jsonpath='{.spec.ports[0].nodePort}')
IP=$(kubectl get node controlplane -o jsonpath='{.status.addresses[?(@.type=="InternalIP")].address}')
curl -s $IP:$NP | grep -o '<title>.*</title>'
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: static Pod = `/etc/kubernetes/manifests/` 에 yaml. 미러 Pod 이름에는 `-<노드명>` 이 붙는다.

## 참고 문서

- https://kubernetes.io/docs/tasks/configure-pod-container/static-pod/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q03 →](../q03_kubelet_cert_info/question.md)
