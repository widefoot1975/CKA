# q15 — Capture events caused by killing kube-proxy · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work from `controlplane`; answer files go to `/opt/course/15` on `controlplane`.
>
> 1. Write a `kubectl` command to `/opt/course/15/cluster_events.sh` that shows the latest events of the whole cluster ordered by `metadata.creationTimestamp`.
> 2. Delete the kube-proxy Pod running on `node01` and save the events this caused to `/opt/course/15/pod_kill.log`.
> 3. On `node01`, kill the containerd container of the (new) kube-proxy Pod and save the events this caused to `/opt/course/15/container_kill.log`.

**해석**

`controlplane` 에서 작업하고, 답안 파일은 `controlplane` 의 `/opt/course/15` 에 쓴다.

1. 클러스터 전체의 최근 이벤트를 `metadata.creationTimestamp` 순으로 보여 주는 `kubectl` 명령을 `/opt/course/15/cluster_events.sh` 에 쓴다.
2. `node01` 에서 도는 kube-proxy Pod를 지우고, 그 때문에 생긴 이벤트를 `/opt/course/15/pod_kill.log` 에 저장한다.
3. `node01` 에서 (새) kube-proxy Pod의 containerd 컨테이너를 죽이고, 그 때문에 생긴 이벤트를 `/opt/course/15/container_kill.log` 에 저장한다.

## 모범 풀이

```bash
echo 'kubectl get events -A --sort-by=.metadata.creationTimestamp' > /opt/course/15/cluster_events.sh

P=$(kubectl -n kube-system get pod -l k8s-app=kube-proxy --field-selector spec.nodeName=node01 -o name)
kubectl -n kube-system delete $P
sleep 5
bash /opt/course/15/cluster_events.sh | grep kube-proxy | tail -8 > /opt/course/15/pod_kill.log
```

Pod 삭제 → DaemonSet이 새 Pod 생성(`SuccessfulCreate`, `Scheduled`, `Pulled`, `Created`, `Started`, 옛 Pod `Killing`).

```bash
ssh node01
crictl ps --name kube-proxy               # 컨테이너 ID
crictl stop <ID> && crictl rm <ID>
exit
sleep 5
bash /opt/course/15/cluster_events.sh | grep kube-proxy | tail -4 > /opt/course/15/container_kill.log
```

컨테이너만 죽이면 Pod는 그대로이고 kubelet이 컨테이너를 다시 만듭니다. 이벤트가 `Created`·`Started`(재시작 카운트 증가) 정도로 훨씬 적은 것이 차이입니다.

## 검증

```bash
cat /opt/course/15/pod_kill.log /opt/course/15/container_kill.log
kubectl -n kube-system get pod -l k8s-app=kube-proxy -o wide     # RESTARTS 증가 확인
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Pod 삭제는 컨트롤러가 새 Pod를 만들고, 컨테이너 삭제는 kubelet이 같은 Pod 안에서 재시작한다. 이벤트 정렬은 `--sort-by`.

## 참고 문서

- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_events/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q16 →](../q16_namespaced_resources_roles/question.md)
