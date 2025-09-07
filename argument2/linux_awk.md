## awk 정리

#### 개요

- awk는 패턴 스캐닝과 처리를 위해 설계된 풀 기능 프로그래밍 언어.
- 특히 컬럼(열) 기반 텍스트 처리에 강력함.
- 로그 분석, CSV 처리, 리포트 생성 등에 자주 사용됨.

#### 주요 기능

1. Pattern Matching (패턴 매칭)
   - sed처럼 특정 패턴에 맞는 줄만 골라서 작업 수행 가능.
   - 예: “error”가 포함된 줄만 출력
   ```bash
   awk '/error/ {print}' file.txt
   ```
2. Built-in Variables (내장 변수)

   - FS : 입력 필드 구분자 (기본은 공백)
   - OFS : 출력 필드 구분자
   - NR : 현재 레코드 번호(줄 번호)
   - 예: 각 줄 번호와 첫 번째 필드 출력

   ```bash
   awk '{print NR, $1}' file.txt
   ```

3. Arithmetic & String Operations (산술/문자열 연산)

   - 컬럼 값에 대해 수학적 계산, 문자열 조작 가능.
   - 예: 두 번째 필드 값에 10 더하기

   ```bash
   awk '{print $2+10}' file.txt
   ```

4. Associative Arrays (연관 배열)
   - 문자열을 키로 사용하는 배열 지원.
   - 데이터 집계, 빈도수 계산 등에 활용 가능.
   - 예: 단어 빈도수 세기
   ```bash
   awk '{count[$1]++} END {for (word in count) print word, count[word]}' file.txt
   ```
5. 정리

- awk는 단순 텍스트 출력만 하는 도구가 아니라,패턴 매칭 + 필드 기반 처리 + 수학/문자열 연산 + 배열 활용이 가능한 작은 프로그래밍 언어.
- 특히 CSV, 로그 파일, 공백/탭 구분 데이터 처리에 매우 강력함.

#### awk 실전 예제: 로그 파일에서 IP별 요청 개수 세기

- 가정 로그

```plane
192.168.0.1 - - [05/Sep/2025:10:00:01] "GET /index.html"
192.168.0.2 - - [05/Sep/2025:10:00:02] "GET /about.html"
192.168.0.1 - - [05/Sep/2025:10:00:03] "GET /contact.html"
192.168.0.3 - - [05/Sep/2025:10:00:04] "GET /index.html"
192.168.0.2 - - [05/Sep/2025:10:00:05] "GET /login.html"
192.168.0.1 - - [05/Sep/2025:10:00:06] "GET /logout.html"
```

- 명령어

```bash
awk '{count[$1]++} END {for (ip in count) print ip, count[ip]}' access.log | sort -k2 -nr
```

- 단계별 설명

  1.  {count[$1]++}

  - $1은 로그의 첫 번째 필드(즉, IP 주소).
  - IP 주소를 키로 하는 배열 count에 누적.

  2.  END {for (ip in count) print ip, count[ip]}

  - 모든 줄을 읽은 뒤, 배열에 저장된 IP별 요청 횟수 출력.

  3.  | sort -k2 -nr

  - 두 번째 필드(요청 수) 기준으로 내림차순 정렬.

- 결과

```bash
192.168.0.1 3
192.168.0.2 2
192.168.0.3 1
```
