# 눅스 입문 교안 – 네트워크 & Bash 스크립트

## 1장. 네트워크 기초 명령어

### 1.1 curl

- 용도: 서버와 데이터 송수신, API 호출, 파일 업/다운로드
- 주요 옵션:
  - `-X`: 요청 메서드 지정 (GET/POST/PUT/DELETE)
  - `-d`: 데이터 전송 (폼, JSON)
  - `-H`: 헤더 추가
  - `-o`/`-O`: 파일 저장
  - `-F`: 파일 업로드
- 활용:
  - API 응답 확인, 토큰 인증 테스트
  - 크론탭·쉘 스크립트 자동화와 결합

```bash
# GET 요청
curl -s -X GET 'https://api.example.com/status'

# 헤더 추가
curl -s -H 'Authorization: Bearer TOKEN' https://api.example.com/me

# POST(JSON) 전송
curl -s -X POST \
  -H 'Content-Type: application/json' \
  -d '{"name":"alice"}' \
  https://api.example.com/users

# 파일 다운로드
curl -L -o file.bin https://example.com/file.bin

# 파일 업로드 (multipart/form-data)
curl -F 'file=@/path/to/file.txt' https://example.com/upload
```

### 1.2 wget

- 용도: 파일 다운로드에 특화
- 주요 옵션:
  - `-c`: 이어받기
  - `-r`: 재귀 다운로드
  - `-P`: 저장 경로 지정
  - `-b`: 백그라운드 실행
- 활용:
  - 대용량 ISO 이미지 다운로드, 사이트 자료 수집
- 비교: `curl`(API/전송 중심) vs `wget`(다운로드 중심)

```bash
# 단일 파일 다운로드
wget https://example.com/file.iso

# 이어받기 + 저장 경로 지정
wget -c -P ./downloads https://example.com/file.iso

# 사이트 재귀 다운로드 (주의: 트래픽/정책)
wget -r -np -k https://example.com/docs/
```

### 1.3 nslookup & dig

#### nslookup

- 도메인 ↔ IP 매핑 확인
- MX, NS 등 특정 레코드 조회
- 빠른 확인용

```bash
nslookup example.com
nslookup -type=MX example.com
```

#### dig

- `nslookup`보다 상세하고 유연
- `+short`, `+trace`로 간결 출력·경로 추적 가능
- 권한 네임서버, TTL, 전파 지연 진단에 유리

```bash
dig +short example.com
dig +trace example.com
dig MX example.com
```

- 활용:
  - DNS 오류 진단, 외부/내부 DNS 응답 비교
  - 메일 문제 시 `MX`/`TXT` 레코드 확인

### 1.4 NTP & chronyd

- NTP(Network Time Protocol): 네트워크 내 시스템 시계 동기화
- 원자시계, GPS 기반 서버와 연동
- `chronyd`: `ntpd`의 경량 대체제
  - 가상화·불안정 네트워크에 최적화, 빠른 수렴/안정성
- 활용: 로그·트랜잭션 타임스탬프 일관성, 분산 시스템 시간 오차 최소화

```bash
# chrony 상태 확인
chronyc tracking
chronyc sources -v
```

### 1.5 ping

- 원리: ICMP Echo Request/Reply로 응답 시간(RTT) 측정
- 활용: 연결 확인, 지연·패킷 손실 탐지
- 주요 옵션:
  - `-c <count>`: 지정 횟수만 실행
  - `-i <interval>`: 요청 간격 조정
  - `-W <timeout>`: 응답 대기 시간
- 출력 읽기: RTT(`time=ms`), TTL(경로 홉 수 간접 추정)

```bash
ping -c 4 -i 0.2 -W 2 example.com
```

### 1.6 traceroute

- 원리: TTL을 1부터 늘려 각 라우터 추적 → ICMP Time Exceeded로 홉 확인
- 활용: 병목 위치 확인, 손실 구간 식별, 우회/루프 탐지
- 주요 옵션: `-n`(IP만 표시), `-I`(ICMP), `-T`(TCP)

```bash
traceroute -n example.com
traceroute -I example.com
traceroute -T example.com
```

### 1.7 netstat

- 용도: 네트워크 연결, 라우팅 테이블, 인터페이스 통계 확인
- 주요 옵션: `-a`(모두), `-t`(TCP), `-u`(UDP), `-p`(PID/프로그램), `-r`(라우팅), `-i`(인터페이스)
- 상태: `LISTEN`, `ESTABLISHED`, `TIME_WAIT`, `CLOSE_WAIT`
- 활용: 열린 포트/소켓 추적, 서버 트래픽 모니터링

```bash
netstat -tulnp
netstat -anp | grep LISTEN
```

### 1.8 jq

- 용도: JSON 데이터 파싱·필터링·가공
- 기본 필터: `.`(전체), `.key`(키), `[]`(배열), `|`(체이닝)
- 주요 옵션: `-r`(raw), `-s`(배열 병합), `-c`(compact)
- 활용: API 응답 필터링, 로그 JSON 파싱, 스크립트 자동화

```bash
echo '{"a":1,"b":2}' | jq '.a'

# 배열에서 id만 추출 (raw 출력)
jq -r '.items[] | .id' data.json
```

## 2장. Bash 스크립트 기초 & 심화

### 2.1 기본 구조

```bash
#!/bin/bash
echo "Hello, World!"
```

### 2.2 변수

```bash
name="Alice"
echo "Hello, $name!"
```

### 2.3 조건문

```bash
if [ "$hour" -lt 12 ]; then
  echo "Good morning"
elif [ "$hour" -lt 18 ]; then
  echo "Good afternoon"
else
  echo "Good evening"
fi
```

- 문자열 비교: `=`, `!=`, `-z`, `-n`
- 숫자 비교: `-eq`, `-ne`, `-gt`, `-lt`
- 파일 테스트: `-f`, `-d`, `-r`, `-w`, `-x`

### 2.4 반복문

```bash
for i in 1 2 3 4 5; do
  echo "Number: $i"
done
```

```bash
counter=0
while [ $counter -lt 5 ]; do
  echo "Counter: $counter"
  counter=$((counter+1))
done
```

### 2.5 함수

```bash
greet() {
  echo "Hello, $1!"
}
greet "Alice"
```

### 2.6 에러 처리

```bash
file="example.txt"
if [ ! -f "$file" ]; then
  echo "Error: $file not found"
  exit 1
fi
```

## 3장. 네트워크 명령어 심화 (실무 활용)

### 3.1 트러블슈팅 시나리오

- 서버 접속 불가:
  - `ping` → 네트워크 도달 여부
  - `traceroute` → 어느 홉에서 끊기는지 확인
  - `netstat -tulnp` → 서버가 포트 열었는지 확인
- DNS 문제:

  - `dig +short example.com` → 올바른 IP 확인

  - `dig MX example.com` → 메일 서버 확인

- 응답 지연:
  - `ping` RTT로 지연 파악
  - `traceroute`로 병목 구간 확인
- API 응답 문제:
  - `curl -v` → 요청/응답 확인
  - `jq`로 JSON 응답 파싱

### 3.2 로그 분석 + 자동화

- `wget` + `cron`: 정기 데이터 다운로드
- `curl` + `jq`: REST API 모니터링
- `ping` + 메일: 서버 장애 알림 스크립트

### ✅ 최종 정리

- 네트워크 기본 도구(`ping`, `traceroute`, `netstat`, `nslookup`, `dig`)는 연결 문제 진단에 필수
- 데이터 송수신 도구(`curl`, `wget`)와 JSON 파서(`jq`)는 API 테스트·자동화에 활용
- Bash 스크립트는 명령어를 자동화·연계하여 반복 작업과 모니터링에 사용
