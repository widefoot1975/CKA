# q01 — Extract information from a kubeconfig file · 풀이

← 문제: **[question.md](question.md)**

## 문제 (해석)

**원문**

> A kubeconfig file is stored at `/opt/course/1/kubeconfig`. Read it and save the following.
>
> 1. Save every context name defined in it to `/opt/course/1/contexts`, one name per line.
> 2. Save the name of the active (current) context to `/opt/course/1/current-context`.
> 3. Save the client certificate of user `account-0027`, base64-decoded (PEM text), to `/opt/course/1/cert`.

**해석**

`/opt/course/1/kubeconfig` 에 있는 kubeconfig 파일에서 다음 정보를 뽑아 저장한다.

1. 파일에 정의된 모든 context 이름을 한 줄에 하나씩 `/opt/course/1/contexts` 에 저장한다.
2. 현재 활성 context 이름을 `/opt/course/1/current-context` 에 저장한다.
3. 사용자 `account-0027` 의 클라이언트 인증서를 base64 디코딩한 PEM 텍스트로 `/opt/course/1/cert` 에 저장한다.

## 모범 풀이

```bash
KC=/opt/course/1/kubeconfig

# 1) context 이름만
kubectl --kubeconfig $KC config get-contexts -o name > /opt/course/1/contexts

# 2) 현재 context
kubectl --kubeconfig $KC config current-context > /opt/course/1/current-context

# 3) 사용자 이름부터 확인 — 파일 안에서는 account-0027@internal 처럼 접미사가 붙어 있을 수 있다
kubectl --kubeconfig $KC config view -o jsonpath='{.users[*].name}'; echo
kubectl --kubeconfig $KC config view --raw \
  -o jsonpath='{.users[?(@.name=="account-0027@internal")].user.client-certificate-data}' \
  | base64 -d > /opt/course/1/cert
```

`config view` 는 기본적으로 인증서 데이터를 `DATA+OMITTED` 로 가립니다. **`--raw` 를 빠뜨리면 빈 값이나 가려진 문자열을 디코딩하게 됩니다.**
jsonpath 필터가 헷갈리면 `vim` 으로 파일을 열어 `client-certificate-data` 값을 복사해 `echo <값> | base64 -d` 해도 됩니다.

## 검증

```bash
cat /opt/course/1/contexts /opt/course/1/current-context
openssl x509 -in /opt/course/1/cert -noout -subject   # CN 에 account-0027 이 보여야 한다
```

## 오답 원인 / 배운 점

- **왜 틀렸나**:
- **기억할 것**: `--raw` 없이는 인증서가 안 나온다. kubeconfig 안의 user 이름은 문제에 적힌 이름과 정확히 같지 않을 수 있으니 먼저 목록을 본다.

## 참고 문서

- https://kubernetes.io/docs/reference/kubectl/generated/kubectl_config/
- https://kubernetes.io/docs/reference/kubectl/jsonpath/

---

[↑ 문항 목록](../README.md) · [← 문제로](question.md) · [다음 문제 q02 →](../q02_helm_operator_crd/question.md)
