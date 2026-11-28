# q06 — Bring a stopped kubelet back on the control plane · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> The kubelet on node `controlplane` is not running and the node is NotReady.
>
> 1. Find out why the kubelet does not start and fix it.
> 2. Confirm that `controlplane` is `Ready` again.
> 3. Create Pod `success` (image `nginx:1-alpine`) in Namespace `default` and make sure it runs.

**해석**

노드 `controlplane` 의 kubelet이 멈춰 있고 노드가 NotReady 상태다.

1. kubelet이 시작되지 않는 원인을 찾아 고친다.
2. `controlplane` 이 다시 `Ready` 인지 확인한다.
3. Namespace `default` 에 Pod `success`(이미지 `nginx:1-alpine`)를 만들고 실행되는지 확인한다.

## 모범 풀이

진단 순서입니다.

```bash
systemctl status kubelet                 # inactive? 또는 activating (auto-restart)?
systemctl start kubelet; systemctl status kubelet
journalctl -u kubelet --no-pager | tail -30
systemctl cat kubelet                    # 실제로 실행하는 ExecStart 와 drop-in 파일 위치
```

| 증상 | 원인 | 조치 |
|---|---|---|
| `status=203/EXEC` | ExecStart의 바이너리 경로가 틀림 | `which kubelet` 의 경로로 drop-in(`10-kubeadm.conf`)을 고친다 |
| `failed to load kubelet config file` | `--config` 경로나 `config.yaml` 오류 | `/var/lib/kubelet/config.yaml` 확인 |
| `inactive (dead)`, 오류 없음 | 서비스가 꺼져 있을 뿐 | `systemctl enable --now kubelet` |

```bash
which kubelet                                        # /usr/bin/kubelet
vim <systemctl cat 에 나온 10-kubeadm.conf 경로>       # ExecStart=/usr/bin/kubelet ... 로 수정
systemctl daemon-reload
systemctl enable --now kubelet
kubectl get node
kubectl run success --image=nginx:1-alpine
```

**unit 파일을 고친 뒤에는 `daemon-reload` 를 빠뜨리지 마세요.** 그대로 재시작하면 옛 설정으로 다시 실패합니다.

## 검증

```bash
kubectl get node controlplane          # Ready
kubectl get pod success -o wide        # Running
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `systemctl cat kubelet` 으로 실제 ExecStart를 본다. 203/EXEC = 실행 파일 경로 문제. unit 수정 후 daemon-reload.

## 참고 문서

- https://kubernetes.io/docs/tasks/debug/debug-cluster/
- https://kubernetes.io/docs/reference/setup-tools/kubeadm/kubeadm-init/#kubelet-drop-in

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q07 →](../q07_etcd_version_snapshot/question.md)
