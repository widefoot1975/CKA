# q07 — Scripts that report node and pod resource usage · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> metrics-server is already running in the cluster. Create two shell scripts that call `kubectl`.
>
> 1. `/opt/course/7/node.sh` prints the resource usage of the nodes.
> 2. `/opt/course/7/pod.sh` prints the resource usage of Pods including their individual containers.

**해석**

클러스터에 metrics-server가 이미 동작 중이다. `kubectl` 을 호출하는 셸 스크립트 두 개를 만든다.

1. `/opt/course/7/node.sh` 는 노드의 리소스 사용량을 출력한다.
2. `/opt/course/7/pod.sh` 는 Pod의 리소스 사용량을 컨테이너별로 출력한다.

## 모범 풀이

```bash
cat > /opt/course/7/node.sh <<'EOF'
kubectl top node
EOF

cat > /opt/course/7/pod.sh <<'EOF'
kubectl top pod --containers=true
EOF

bash /opt/course/7/node.sh
bash /opt/course/7/pod.sh
```

`kubectl top pod -h` 로 옵션을 확인하세요. 컨테이너별 출력은 `--containers` 입니다. 범위를 특정하지 않았으므로 기본 namespace 그대로 두어도 되고, 모든 namespace를 보려면 `-A` 를 붙입니다.

## 검증

```bash
bash /opt/course/7/pod.sh | head      # POD / NAME / CPU / MEMORY 열이 보여야 한다
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `kubectl top` 은 metrics-server(Metrics API)가 있어야 동작한다. 컨테이너별 = `--containers`.

## 참고 문서

- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_top/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q08 →](../q08_upgrade_and_join_node/question.md)
