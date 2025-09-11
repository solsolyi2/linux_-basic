## nslookup & dig

### 1. nslookup

- 특징

  - 리눅스, 유닉스, 윈도우에서 사용 가능한 DNS 조회 도구
  - 도메인 이름 ↔ IP 주소 변환
  - 네트워크 문제, DNS 오류 진단 시 사용

- 주요 활용 (Use Case)

  - 도메인 → IP 변환

  ```bash
  nslookup google.com
  ```

  - 역방향 조회 (Reverse DNS)

  ```bash
  nslookup 93.184.216.34
  ```

  - 특정 레코드 조회 (MX, NS 등)

  ```bash
  nslookup -type=MX gmail.com
  ```

  - 특정 DNS 서버 지정

  ```bash
   nslookup google.com 8.8.8.8
  ```

- 출력 정보

  - Server: 조회에 사용된 DNS 서버

  - Address: DNS 서버의 IP 주소

  - Query Result: 조회 결과(IP/도메인)

  - TTL (Time to Live): 캐시 유효 시간

### 2. dig (Domain Information Groper)

- 특징

  - 리눅스/유닉스에서 주로 사용

  - nslookup보다 더 상세하고 유연한 출력

  - DNS 문제 진단에 선호

- 주요 활용

  - 도메인 → IP 조회

  ```bash
   dig google.com
  ```

  - 역방향 조회

  ```bash
  dig -x 142.251.214.142
  ```

  - 특정 레코드 조회

  ```bash
  dig gmail.com MX
  ```

  - 특정 DNS 서버 지정

  ```bash
   dig @8.8.8.8 google.com
  ```

DNS 문제 해결 (전파 지연, 권한 서버 확인)

### 3. dig 주요 옵션

- \+short : 간단 출력

```bash
dig +short example.com
```

- \+trace : 루트 서버부터 전체 경로 추적

```bash
dig +trace example.com
```

- @server : 특정 DNS 서버 지정

```bash
dig @1.1.1.1 example.com
```

- \-t <type> : 레코드 타입 지정 (A, MX, NS, CNAME 등)

```bash
dig example.com NS
```

- \-x : 역방향 조회

```bash
dig -x 8.8.8.8
```

### 4. dig 출력 정보

- Question: 질의 내용

- Answer Section: 응답된 레코드 (IP, 도메인 등)

- Authority Section: 권한 네임서버 목록

- Additional Section: 추가 정보 (IP 등)

- Query Time: 응답 소요 시간

- Server: 사용된 DNS 서버

### 5. nslookup vs dig 비교

| 항목        | nslookup          | dig                           |
| ----------- | ----------------- | ----------------------------- |
| 사용 난이도 | 쉽고 간단         | 다소 복잡하지만 강력          |
| 출력        | 간단, 기본 정보   | 상세, 원하는 정보만 뽑기 가능 |
| 대화형 모드 | 지원 (set type=…) | 단일 명령 위주                |
| 실무 활용   | 빠른 확인용       | 정밀 진단, 스크립트 활용      |

### 정리

- nslookup: 간단 확인, 윈도우에서도 기본 지원 → 빠른 점검용

- dig: 정밀 진단, 스크립트·자동화 활용 → 서버 운영/실무에 적합
