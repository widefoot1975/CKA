# CKA 모의시험 오답 노트

[CKA (Certified Kubernetes Administrator)](https://www.cncf.io/training/certification/cka/) 준비 과정에서 푼 모의시험을 **회차별 → 문제별**로 정리하는 저장소입니다.

- 시험 형식: 실습형(performance-based), **120분**, 합격선 **66%**
- 커리큘럼: [CNCF 공식 curriculum](https://github.com/cncf/curriculum) — **v1.35** 기준

> 공개 저장소입니다. 실제 시험 문제 원문은 옮기지 않고, 요구사항을 직접 정리한 표현으로만 기록합니다.

**시험 직전에는 [exam_guide.md](exam_guide.md) 하나만 읽으면 되도록 정리해 두었습니다** — 시험 형식, 2025~2026 트렌드, 도메인별 핵심, 트러블슈팅 절차, 함정 40선, 당일 체크리스트, 주제별 연습 문제 매핑.

**시험까지 10일이 남았다면 [study_plan/](study_plan/README.md) 을 따라가세요** — 하루 1시간씩 [1일차](study_plan/day01.md)부터 [10일차](study_plan/day10.md)까지, 날마다 읽을 곳·풀 문제·핵심 명령을 정리한 학습 계획입니다.

## 출제 범위와 트렌드

공식 커리큘럼(`CKA_Curriculum_v1.35.pdf`)의 도메인과 비중입니다. **배점 순서가 곧 공부 순서**입니다.


| 도메인                                                    | 비중      | 세부 항목                                                                                                                       |
| ------------------------------------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------- |
| **Troubleshooting**                                    | **30%** | 클러스터·노드 / 클러스터 컴포넌트 / **리소스 사용량 모니터링** / **컨테이너 출력 스트림** / 서비스·네트워킹                                                         |
| **Cluster Architecture, Installation & Configuration** | **25%** | RBAC / 인프라 사전 준비 / kubeadm / 클러스터 수명주기 / **HA 컨트롤 플레인** / **Helm·Kustomize** / **확장 인터페이스(CNI·CSI·CRI)** / **CRD·operator** |
| **Services & Networking**                              | **20%** | 파드 간 연결성 / NetworkPolicy / Service 타입·엔드포인트 / **Gateway API** / Ingress / CoreDNS                                           |
| **Workloads & Scheduling**                             | **15%** | 롤링 업데이트·롤백 / ConfigMap·Secret / **워크로드 오토스케일링** / 자가 치유 primitives / 파드 admission·스케줄링                                      |
| **Storage**                                            | **10%** | StorageClass·동적 프로비저닝 / 볼륨 타입·접근 모드·reclaim 정책 / PV·PVC 관리                                                                  |




### 2025년 개정으로 들어온 것들 (굵게 표시한 항목)

CKA는 2025년에 커리큘럼이 크게 개정되면서 **"클러스터를 운영한다"에서 "클러스터를 확장하고 현대적 도구로 다룬다"** 쪽으로 무게가 옮겨갔습니다. 예전 자료로만 공부하면 아래를 통째로 빠뜨립니다.


| 신규 항목            | 무엇을 묻나                                                                                         |
| ---------------- | ---------------------------------------------------------------------------------------------- |
| **Helm**         | 차트 저장소 추가, `--version` 고정, 릴리스 설치·업그레이드·롤백, `--reuse-values`, 히스토리, CRD를 포함한 차트 다루기            |
| **Kustomize**    | base/overlay 구조, `namePrefix`·`images`·`replicas`·patch, `kubectl apply -k`                    |
| **Gateway API**  | GatewayClass / Gateway / HTTPRoute, 경로 매칭, 가중치 기반 트래픽 분할, HTTPS listener, Ingress → Gateway 이전 |
| **CRD·operator** | CRD 설치, 커스텀 리소스 생성, `kubectl api-resources` 로 확인, operator 배포                                  |
| **워크로드 오토스케일링**  | HPA(`autoscaling/v2`, `behavior`), resource requests 전제, metrics-server 의존성                    |
| **확장 인터페이스**     | CRI(`crictl`), CNI 설치·장애, CSI 드라이버·`volumeMode`                                                |
| **HA 컨트롤 플레인**   | 멤버 구성·검증, 한 멤버 장애 시 진단                                                                         |
| **리소스 사용량 모니터링** | metrics-server, `kubectl top`, 요청·제한 대비 실사용 분석                                                 |
| **컨테이너 출력 스트림**  | `kubectl logs` 의 `--previous`·`-c`·`--all-containers`, 사이드카 로깅                                 |




### 반대로 비중이 줄어든 것

- **etcd 백업·복구**가 커리큘럼 항목에서 빠졌습니다. "클러스터 수명주기 관리"에 흡수된 형태라 안 나온다고 단정할 수는 없지만, 예전처럼 고정 출제로 보고 시간을 크게 쓸 이유는 줄었습니다.
- 도메인 이름은 LF 공식 시험 페이지 기준 **Services & Networking** 입니다.



### 2026년 기준으로 알아 둘 변화

커리큘럼 문서가 아니라 쿠버네티스와 생태계가 바뀐 것들입니다. 옛 풀이를 그대로 따라 하면 여기서 막힙니다.


| 변화                                                                              | 시점            | 이 저장소에 반영한 곳                                                     |
| ------------------------------------------------------------------------------- | ------------- | ---------------------------------------------------------------- |
| **Ingress NGINX 은퇴** — 이후 릴리스·보안 패치 없음, Gateway API로 이전 권고                      | 2026-03       | C-q09·F-q08 (Ingress → Gateway 이전), E-q09                        |
| **Endpoints API deprecated** — `kubectl get ep` 가 경고를 내고, EndpointSlice가 실제 데이터 | v1.33         | 모든 검증을 `get endpointslice -l kubernetes.io/service-name=<svc>` 로 |
| **네이티브 사이드카 GA** — `initContainers` + `restartPolicy: Always`                   | v1.33         | A-q16, C-q15, D-q16, E-q07                                       |
| **kube-proxy nftables 모드 GA**, **IPVS 모드 deprecated**                           | v1.33 / v1.35 | C-q17                                                            |
| **In-place Pod resize GA** — `kubectl patch pod --subresource resize`           | v1.35         | A-q14, C-q14, F-q17                                              |
| `kubectl autoscale` 이 `--cpu-percent` 대신 `--cpu`/`--memory`                     | v1.34 레퍼런스    | B-q05, E-q05                                                     |
| etcd 3.6: `etcdctl snapshot restore` 제거 → `etcdutl`                             | etcd 3.6      | cheatsheet, exam_guide                                           |
| Helm 4 출시 (`--atomic` → `--rollback-on-failure` 등)                              | 2025-11       | A-q03, D-q01                                                     |
| Bitnami 무료 카탈로그 축소 — 공개 차트의 이미지 pull 실패가 흔해짐                                    | 2025-08~09    | A-q03 을 cert-manager 차트로 교체                                      |




### 출제 형태

- 전 문항이 실습형입니다. 객관식이 없습니다.
- 2025년 개편 이후에는 **문제마다 지정된 호스트로** `ssh` 해서 풉니다. 문제마다 클러스터가 다르고, 그 호스트의 `kubectl` 은 이미 해당 클러스터를 가리킵니다. 지정 호스트가 아닌 곳에서 작업하면 정답을 만들어도 0점이고, 다음 문제로 가기 전에 `exit` 로 베이스 터미널에 돌아옵니다.
- 응시 후기에 따르면 각 호스트에 `k` alias와 자동완성이 미리 설정되어 있고, 직접 만든 alias·`.vimrc` 는 다른 호스트로 넘어가면 사라집니다. 설정에 시간을 쓰지 않습니다.
- 시험 중 열람 가능한 문서는 **kubernetes.io/docs, kubernetes.io/blog, helm.sh/docs, gateway-api.sigs.k8s.io**(Gateway API 문서는 CKA만)입니다. 그래도 옵션 이름은 `--help` 가 가장 빠릅니다.
- 배점이 문제마다 표시됩니다. 큰 것부터 푸는 것이 정석이고, 3분 안에 진입점이 안 보이면 넘어갑니다.

이 저장소의 `question.md` 메타 표 `Host` 행은 이 형식을 따릅니다. `ssh k8s-c1` 은 그 클러스터의 작업
호스트(`kubectl` 이 설정된 곳), `→ ssh worker01` 은 거기서 다시 들어가는 노드입니다. 연습 랩에서는
호스트 이름을 자기 환경(예: kubeconfig 컨텍스트 하나 = 호스트 하나)에 맞춰 읽으면 됩니다.

### 시간 예산

120분에 100점이므로 **1점당 1.2분**이 실제 배분입니다. 이 저장소는 여기에 맞춰 문항마다 `목표` 시간을 넣어 두었습니다.


| 구분              | 배분             | 이유                                    |
| --------------- | -------------- | ------------------------------------- |
| 일반 문항           | 배점 × **1분**    | 리소스를 만들고 검증하는 작업                      |
| Troubleshooting | 배점 × **1.33분** | 원인을 좁히는 시간이 더 든다                      |
| 합계              | **110분**       | 남는 10분은 호스트 이동(`ssh`/`exit`)과 마지막 검증용 |


목표 시간은 **측정값이 아니라 예산**입니다. 실제 벽시계 시간이 예산을 넘는 작업도 있습니다 — 패키지 설치를 기다리는 `kubeadm` 업그레이드, 정적 파드 재시작 대기 같은 것들이 그렇습니다. **그런 문항은 배점 대비 시간이 나쁘다는 신호이므로 시험장에서는 뒤로 미루는 것이 맞습니다.** 예산을 어디서 넘겼는지가 다음에 공부할 주제입니다.

풀고 나면 `question.md` 맨 아래 `## Record` 표에 걸린 시간과 점수를 적고 `python3 scripts/update_progress.py` 를 실행하세요. 회차 README의 `실제`·`결과` 칸이 채워집니다.

## 디렉터리 구조

```
.
├── README.md                   # 이 파일 — 출제 트렌드, 진행 현황, 도메인별 자신감, 반복 오답
├── exam_guide.md               # 시험 전 최종 정리 — 이것 하나만 읽고 시험 보기
├── cheatsheet.md               # 시험장에서 쓸 kubectl 단축과 빈출 절차
├── study_plan/                 # 시험 전 10일 학습 계획 (하루 1시간, day01 ~ day10)
├── scripts/
│   └── update_progress.py      # question.md 의 풀이 기록으로 README 진행 표를 채운다
├── .gitignore
├── mock_exam_a/                # 모의고사 A — 17문항 100점 (심화)
│   ├── README.md               # 회차 요약: 문항 표, 도메인별 실점, 회고
│   └── q01_… ~ q17_…/
│       ├── question.md         # [영문] 문제 (Setup 안내만 한글) + 내 풀이 기록
│       ├── solution.md         # [한글] 해석 + 풀이
│       ├── setup.sh            # 문제 상황을 만드는 스크립트
│       └── cleanup.sh          # 실습 후 정리 스크립트
├── mock_exam_b/                # 모의고사 B — 17문항 100점 (심화)
├── mock_exam_c/                # 모의고사 C — 17문항 100점 (심화)
├── mock_exam_d/                # 모의고사 D — 17문항 100점 (기본)
├── mock_exam_e/                # 모의고사 E — 17문항 100점 (기본)
├── mock_exam_f/                # 모의고사 F — 17문항 100점 (기본)
├── CKA 시뮬레이터 A/           # killer.sh Simulator A 재구성 — 17문항 100점 + Preview 3, Killercoda two-node 에서 실습
└── CKA 시뮬레이터 B/           # killer.sh Simulator B 재구성 — 17문항 100점, Killercoda two-node 에서 실습
```

**모의고사는 난이도가 다른 두 묶음입니다.** **D·E·F(기본)** 는 한 문제에 한 가지 개념만 묻고 단계가 2~4개로 짧아, 처음 풀거나 시험 직전 감을 잡을 때 씁니다. **A·B·C(심화)** 는 한 문제에 여러 단계와 함정이 섞여 있어 실력 점검용입니다. 권장 순서는 D → E → F → A → B → C 입니다.

**모든 세트는 각각 독립된 전 범위 모의고사입니다.** 여섯 세트 모두 공식 도메인 비중(30/25/20/15/10)을 그대로 지키고, 같은 커리큘럼 항목을 세트마다 다른 시나리오로 다룹니다. 한 세트만 풀어도 범위가 치우치지 않고, 한 묶음(세 세트)을 다 풀면 커리큘럼 항목을 여러 각도로 훑게 됩니다. 다만 로그 스트림·PV 재사용·볼륨 확장·DNS처럼 세트마다 한 번씩 나오는 핵심 항목은 쓰는 기법(`--previous`, `claimRef` 해제, `--reuse-values` 등)이 겹칩니다 — 반복 학습용으로 의도한 부분입니다.

## 문제와 풀이를 파일로 나누는 이유

문제 폴더에 `README.md`를 두지 않습니다. GitHub는 폴더를 열면 README를 자동으로 펼치기 때문에, 그 안에 답이 있으면 볼 때마다 스포일러가 됩니다.


| 파일 | 언어 | 내용 |
|---|---|---|
| `question.md` | **영문** | 메타 표 → Setup(스크립트 실행 안내, 한글) → 문제(`## Task`) → 내가 입력한 명령(`## My attempt`) → 풀이 기록(`## Record`) |
| `solution.md` | **한글** | 문제 해석 → 모범 풀이 → 검증 → 오답 원인 → 참고 문서 |
| `setup.sh` / `cleanup.sh` | — | 문제 상황 만들기 / 실습 후 정리. Setup 명령은 이 스크립트에만 있습니다 |


**문제를 영문으로 쓰는 이유는 실제 시험이 영문이기 때문입니다.** 한글로만 풀다가 시험장에서 영문 지문을 만나면 요구사항을 잘못 읽는 일이 생깁니다. `solution.md` 맨 앞에 **한글 해석**을 두었으니, 풀이를 보기 전에 내가 영문을 제대로 읽었는지 먼저 대조하세요.

## 푸는 순서

1. 회차 `README.md` 의 문항 표에서 문제를 고릅니다.
2. `question.md` **만** 엽니다. `## Setup` 의 안내대로 `setup.sh` 를 실행해 문제 상황을 만듭니다.
3. 메타 표의 `Host` 로 `ssh` 해서 직접 풀고, 입력한 명령을 `## My attempt` 에 그대로 붙입니다. **틀린 명령도 지우지 마세요.**
4. `solution.md` 를 엽니다. 한글 해석으로 문제를 제대로 읽었는지 먼저 확인하고, 그다음 모범 풀이와 비교합니다. 틀렸으면 `## 오답 원인 / 배운 점` 을 채웁니다.
5. `question.md` 맨 아래 `## Record` 표에 한 줄을 적습니다(날짜, 걸린 분, 얻은 점수). 다시 풀 때마다 한 줄씩 늘리며, 첫 줄이 모의고사 점수이고 그 아래는 복습입니다.
6. `python3 scripts/update_progress.py` 를 실행하면 회차 README의 `실제`·`결과`·도메인별 실점과 아래 진행 현황·도메인별 손실이 채워집니다. **결과는 `## Record` 에만 적고 README 표는 손으로 고치지 않습니다.**
7. `cleanup.sh` 로 정리하고, 페이지 맨 아래 링크로 다음 문제로 넘어갑니다.

## 새 회차 / 문제 추가하기

```bash
mkdir -p mock_exam_g/q01_<주제_스네이크케이스>
# question.md (영문, 맨 아래 ## Record 표 포함), solution.md (한글), setup.sh, cleanup.sh 를 만들고
# mock_exam_g/README.md 문항 표에 한 줄 추가 (scripts/update_progress.py 의 SETS 에도 g 추가)
```

> `.gitignore` 에 `*.key`, `*.crt`, `kubeconfig`, `*.db` 를 넣어 두었습니다. 공개 저장소이므로 인증서·kubeconfig·etcd 스냅샷이 실수로 올라가지 않게 막습니다.



## 진행 현황

`응시일`·`실제 소요`·`점수`·`합격` 은 `scripts/update_progress.py` 가 각 문제의 `## Record` 첫 줄로 채웁니다. `회고` 만 손으로 체크합니다.


| 회차                               | 문항  | 배점  | 목표 시간 | 응시일 | 실제 소요 | 점수    | 합격(66) | 회고  |
| -------------------------------- | --- | --- | ----- | --- | ----- | ----- | ------ | --- |
| [mock_exam_a](mock_exam_a/) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [mock_exam_b](mock_exam_b/) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [mock_exam_c](mock_exam_c/) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [mock_exam_d](mock_exam_d/) (기본) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [mock_exam_e](mock_exam_e/) (기본) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [mock_exam_f](mock_exam_f/) (기본) | 17 | 100 | 110분 |  |  | / 100 | ☐ | ☐ |
| [CKA 시뮬레이터 A](CKA%20시뮬레이터%20A/) (killer.sh 재구성 · Killercoda) | 17 | 100 | 103분 |  |  | / 100 | ☐ | ☐ |
| [CKA 시뮬레이터 B](CKA%20시뮬레이터%20B/) (killer.sh 재구성 · Killercoda) | 17 | 100 | 105분 |  |  | / 100 | ☐ | ☐ |




## 도메인별 자신감

도메인별 **손실 점수**(A~F 칸)는 `scripts/update_progress.py` 가 채웁니다. `자신감` 과 `약점 메모` 만 손으로 적고, 이것으로 공부 시간을 어디에 쓸지 결정합니다.


| 도메인                                                | 비중  | A   | B   | C   | D   | E   | F   | 자신감   | 약점 메모 |
| -------------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | ----- | ----- |
| Troubleshooting | 30% |  |  |  |  |  |  | ☐☐☐☐☐ |  |
| Cluster Architecture, Installation & Configuration | 25% |  |  |  |  |  |  | ☐☐☐☐☐ |  |
| Services & Networking | 20% |  |  |  |  |  |  | ☐☐☐☐☐ |  |
| Workloads & Scheduling | 15% |  |  |  |  |  |  | ☐☐☐☐☐ |  |
| Storage | 10% |  |  |  |  |  |  | ☐☐☐☐☐ |  |




## 반복 오답 목록

같은 주제를 두 번 이상 틀리면 여기에 올립니다. 시험 전날 이 표만 봅니다.


| 주제  | 틀린 횟수 | 관련 문제 | 해결했나 |
| --- | ----- | ----- | ---- |
|     |       |       | ☐    |


