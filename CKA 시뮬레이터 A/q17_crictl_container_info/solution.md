# q17 — Inspect a pod's container on the node with crictl · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Worker nodes are reachable from `cka2556` via `ssh cka2556-node1` and `ssh cka2556-node2`.
>
> 1. In Namespace `project-tiger`, create Pod `tigers-reunite` (image `httpd:2-alpine`) with labels `pod=container` and `container=pod`.
> 2. Find the node the Pod is scheduled on, log in to it and locate the Pod's container with `crictl`.
> 3. Write the container ID and its `info.runtimeType` to `/opt/course/17/pod-container.txt` on `cka2556`.
> 4. Write the container's logs to `/opt/course/17/pod-container.log` on `cka2556`.

**해석**

워커 노드는 `cka2556` 에서 `ssh cka2556-node1`, `ssh cka2556-node2` 로 접속한다.

1. Namespace `project-tiger` 에 라벨 `pod=container`, `container=pod` 를 가진 Pod `tigers-reunite`(이미지 `httpd:2-alpine`)를 만든다.
2. Pod가 스케줄된 노드를 찾아 접속한 뒤 `crictl` 로 그 Pod의 컨테이너를 찾는다.
3. 컨테이너 ID와 `info.runtimeType` 을 `cka2556` 의 `/opt/course/17/pod-container.txt` 에 쓴다.
4. 컨테이너 로그를 `cka2556` 의 `/opt/course/17/pod-container.log` 에 쓴다.

## 모범 풀이

```bash
kubectl -n project-tiger run tigers-reunite --image=httpd:2-alpine --labels=pod=container,container=pod
kubectl -n project-tiger get pod tigers-reunite -o wide       # NODE 확인

ssh cka2556-node1          # 해당 노드
sudo -i
crictl ps --name tigers-reunite                # CONTAINER ID 확인
crictl inspect <ID> | grep runtimeType         # "io.containerd.runc.v2"
crictl logs <ID>
exit; exit
```

결과 파일은 **`cka2556` 에** 만들어야 하므로 값을 복사해 돌아와서 씁니다. 또는 ssh로 원격 실행해 바로 리다이렉트합니다.

```bash
echo "<ID> io.containerd.runc.v2" > /opt/course/17/pod-container.txt
ssh cka2556-node1 'sudo crictl logs <ID>' &> /opt/course/17/pod-container.log
```

**`crictl logs` 는 stderr로도 출력**하므로 `&>` 로 두 스트림을 모두 담아야 httpd 경고 줄까지 들어갑니다.

## 검증

```bash
cat /opt/course/17/pod-container.txt
wc -l /opt/course/17/pod-container.log
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `crictl ps --name`, `crictl inspect`, `crictl logs`. 로그 저장 시 stdout·stderr 둘 다(`&>`). 파일을 쓸 호스트를 확인.

## 참고 문서

- https://kubernetes.io/docs/tasks/debug/debug-cluster/crictl/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 p1 →](../p1_etcd_information/question.md)
