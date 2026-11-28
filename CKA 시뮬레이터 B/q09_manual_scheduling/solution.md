# q09 — Stop the scheduler and place a pod by hand · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Work on `controlplane`.
>
> 1. Stop kube-scheduler in a way that lets you start it again later.
> 2. Create Pod `manual-schedule` (image `httpd:2-alpine`) and confirm it stays unscheduled.
> 3. Act as the scheduler: assign the Pod to node `controlplane` and make sure it runs.
> 4. Start kube-scheduler again and prove it works by creating Pod `manual-schedule2` (image `httpd:2-alpine`) that gets scheduled and runs.

**해석**

`controlplane` 에서 작업한다.

1. 나중에 다시 켤 수 있는 방식으로 kube-scheduler를 멈춘다.
2. Pod `manual-schedule`(이미지 `httpd:2-alpine`)를 만들고 스케줄되지 않은 채로 남는지 확인한다.
3. 스케줄러 대신 Pod를 노드 `controlplane` 에 배정하고 실행되는지 확인한다.
4. kube-scheduler를 다시 켜고, Pod `manual-schedule2`(이미지 `httpd:2-alpine`)가 스케줄되어 실행되는 것으로 정상 동작을 확인한다.

## 모범 풀이

```bash
mv /etc/kubernetes/manifests/kube-scheduler.yaml /etc/kubernetes/
watch crictl ps --name kube-scheduler        # 사라질 때까지
kubectl run manual-schedule --image=httpd:2-alpine
kubectl get pod manual-schedule -o wide      # Pending, NODE <none>
```

`nodeName` 은 생성 후 수정할 수 없으므로 yaml로 뽑아 다시 만듭니다.

```bash
kubectl get pod manual-schedule -o yaml > 9.yaml
# spec 아래에 nodeName: controlplane 추가
kubectl replace --force -f 9.yaml
kubectl get pod manual-schedule -o wide      # Running on controlplane
```

컨트롤 플레인에 `NoSchedule` taint가 있어도 `nodeName` 으로 직접 배정하면 스케줄러를 거치지 않으므로 실행됩니다(`NoExecute` taint는 예외).

```bash
mv /etc/kubernetes/kube-scheduler.yaml /etc/kubernetes/manifests/
kubectl -n kube-system get pod | grep scheduler
kubectl run manual-schedule2 --image=httpd:2-alpine
```

## 검증

```bash
kubectl get pod manual-schedule manual-schedule2 -o wide    # 둘 다 Running
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: static Pod 멈춤 = manifest를 디렉터리 밖으로. 수동 스케줄 = `spec.nodeName` + `replace --force`.

## 참고 문서

- https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#nodename

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q10 →](../q10_storageclass_retain_job/question.md)
