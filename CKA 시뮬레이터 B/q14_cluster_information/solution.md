# q14 — Collect basic facts about the cluster · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> Answer the questions below in `/opt/course/14/cluster-info`, one line each as `<number>: <answer>`.
>
> 1. How many control plane nodes are there?
> 2. How many worker (non control plane) nodes are there?
> 3. What is the Service CIDR?
> 4. Which CNI plugin is configured, and where is its config file?
> 5. Which suffix do static Pods running on `controlplane` get?

**해석**

아래 질문의 답을 `/opt/course/14/cluster-info` 에 한 줄씩 `<번호>: <답>` 으로 쓴다.

1. 컨트롤 플레인 노드는 몇 대인가?
2. 워커(컨트롤 플레인이 아닌) 노드는 몇 대인가?
3. Service CIDR은 무엇인가?
4. 어떤 CNI 플러그인이 설정되어 있고 설정 파일은 어디인가?
5. `controlplane` 에서 도는 static Pod에는 어떤 접미사가 붙는가?

## 모범 풀이

```bash
kubectl get node                                                   # ROLES 열로 1·2번
grep service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml   # 3번
ls /etc/cni/net.d/                                                 # 4번: 파일 이름으로 CNI 확인
cat /etc/cni/net.d/*.conflist | head -20
kubectl -n kube-system get pod | grep controlplane                 # 5번: -controlplane
```

```text
1: 1
2: 1
3: 10.96.0.0/12
4: <CNI 이름>, /etc/cni/net.d/<파일>
5: -controlplane
```

실제 값은 세션마다 확인하세요. kubelet은 기본으로 `/etc/cni/net.d` 에서 이름순 첫 설정 파일을 씁니다.

## 검증

```bash
cat /opt/course/14/cluster-info
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: Service CIDR = apiserver `--service-cluster-ip-range`. CNI = `/etc/cni/net.d`. static Pod 접미사 = `-<노드명>`.

## 참고 문서

- https://kubernetes.io/docs/concepts/extend-kubernetes/compute-storage-net/network-plugins/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q15 →](../q15_cluster_event_logging/question.md)
