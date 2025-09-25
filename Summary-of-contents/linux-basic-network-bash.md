# 리눅스 기본 (20~최종)

## 목차

- 파일 타입 정리
- Inode & 링크 정리
- 디스크 사용량: du & df
- ps 명령어 정리
- top 명령어 요약
- uptime 명령어 정리
- 리눅스 시그널 정리
- 패키지 관리: apt
- 고급 네트워크 진단: mtr / tracepath / tcpdump
- 네트워크 & Bash 스크립트

## 1. 파일 타입 정리

- 리눅스는 디렉토리, 장치, 링크 등도 모두 파일로 취급합니다. `ls -l`의 첫 문자로 구분합니다.

| 구분 | 의미          | 예시                        |
| ---- | ------------- | --------------------------- |
| `-`  | 일반 파일     | 소스코드, 실행파일, 이미지  |
| `d`  | 디렉토리      | 폴더                        |
| `l`  | 심볼릭 링크   | 다른 파일을 가리키는 포인터 |
| `c`  | 문자 디바이스 | `/dev/tty` 등 입력장치      |
| `b`  | 블록 디바이스 | `/dev/sda` 등 디스크        |
| `p`  | 네임드 파이프 | IPC                         |
| `s`  | 소켓          | `/var/run/docker.sock`      |

#### 예시

```bash
ls -l
# -rw-r--r--  1 user group 1234 Sep  9 file.txt
# drwxr-xr-x  2 user group 4096 Sep  9 dir/
# lrwxrwxrwx  1 user group   10 Sep  9 link -> file.txt
```

#### 용어 정리

- `-rw-r--r--`: 권한 비트(소유자/그룹/기타의 읽기/쓰기/실행 권한)
- `1`: 하드 링크 수(디렉토리는 내부적으로 최소 2)
- `user group`: 소유자/그룹
- `1234`: 파일 크기(바이트)
- `Sep  9`: mtime(수정 시각)
- `link -> file.txt`: 심볼릭 링크의 대상 경로 표시

## 2. Inode & 링크 정리

- Inode는 파일 메타데이터와 데이터 블록 위치를 담는 구조체입니다. 파일 이름은 디렉토리에 저장되고, 실제 데이터는 Inode가 가리킵니다.
- 링크 종류
  - 하드 링크: 같은 Inode 공유, 원본 삭제해도 다른 하드 링크가 남으면 데이터 유지
  - 심볼릭 링크: 별도 Inode로 경로를 가리킴, 원본 삭제 시 링크 깨짐

#### 예시

```bash
echo "hello" > a.txt
ln a.txt b.txt     # 하드 링크
ln -s a.txt c.txt  # 심볼릭 링크
ls -li             # inode 번호 확인
```

#### 예시 출력

```text
12345 -rw-r--r-- 2 user group ... a.txt    # 링크 수 2 (a.txt, b.txt)
12345 -rw-r--r-- 2 user group ... b.txt    # 같은 inode 번호 → 동일 데이터
12346 lrwxrwxrwx 1 user group ... c.txt -> a.txt  # 다른 inode, 경로만 가리킴
```

#### 해석

- inode 번호: 파일 시스템 내 고유 식별자
- 링크 수: 하드 링크 개수(디렉토리는 기본 2: 자신/상위)
- 시간 필드: `atime`(접근), `mtime`(내용 수정), `ctime`(메타데이터 변경)

## 3. 디스크 사용량: du & df

- du: 특정 디렉토리/파일 사용량, df: 전체 파일시스템 사용 현황
- du 자주 쓰는 옵션: `-h`(사람 친화), `-s`(합계만), `--max-depth=N`
- df 자주 쓰는 옵션: `-h`(사람 친화), `-T`(FS 타입), `-i`(inode)

#### 예시

```bash
du -sh /var                 # /var 전체 크기
du -h --max-depth=1 /var    # 하위 1단계별 크기
df -hT                      # 전체 디스크/FS 타입
df -i                       # inode 사용량
```

#### 예시 출력(du)

```text
$ du -h --max-depth=1 /var
1.3G    /var/lib
420M    /var/log
1.8G    /var
```

#### 해석(du)

- 각 행: 해당 경로가 차지하는 실제 사용량의 합계
- `--max-depth=1`: 하위 한 단계만 합계 표시(더 깊이 내려가면 상세 분석)

#### 예시 출력(df)

```text
$ df -hT
Filesystem     Type   Size  Used Avail Use% Mounted on
overlay        overlay 60G   20G   38G  35% /
tmpfs          tmpfs  1.9G     0  1.9G   0% /dev
```

#### 해석(df)

- `Type`: 파일시스템 타입(overlay, ext4 등)
- `Size/Used/Avail/Use%`: 총 용량/사용/남은 용량/사용률
- `Mounted on`: 마운트 지점. 루트(`/`)가 가득 차면 시스템 전반 영향

#### inode 관점

```text
$ df -i
Filesystem     Inodes IUsed   IFree IUse% Mounted on
overlay       4000000 30000 3970000    1% /
```

- IUse%가 높으면 작은 파일 많음(공간 남아도 inode 고갈될 수 있음)

용어 정리(du/df)

- du: 파일/디렉토리의 실제 사용량 합산(하드링크/스파스 파일 영향 가능)
- df: 파일시스템 블록/예약블록 기준 잔여 용량(마운트 단위)
- inode: 파일을 식별하는 구조체(파일 개수 한도). `df -i`로 확인
- overlay: 도커 컨테이너 파일시스템 타입 중 하나

#### 핵심 포인트

- `du`는 경로별 실제 사용량, `df`는 파일시스템 전체 용량/잔여
- 루트(`/`)가 가득 차면 서비스 전반 영향 → `du -sh * | sort -h`로 원인 탐색
- inode 고갈은 `df -i`로 확인(파일 수 과다 시 발생)

#### 핵심 포인트

- `du`는 경로별 실제 사용량, `df`는 파일시스템 전체
- 루트(`/`) 사용률↑는 서비스 전반 영향 → `du -sh * | sort -h`로 원인 탐색
- inode 고갈은 `df -i`로 확인(파일 수 과다 때)

## 4. ps 명령어 정리

- 실행 중인 프로세스 조회. 스냅샷 도구(실시간은 top 권장)
- 자주 쓰는 옵션: `-e`(전체), `-f`(풀포맷), `-u USER`, `-p PID`, `aux`(BSD)
- 주요 컬럼: PID/PPID/UID/CMD/%CPU/%MEM/STAT/TTY

#### 예시

```bash
ps -ef                              # 전체 프로세스
ps aux --sort=-%cpu | head -5       # CPU 상위
ps aux --sort=-%mem | head -5       # 메모리 상위
ps -ef | grep nginx                 # 특정 프로세스 찾기
```

#### 예시 출력

```text
$ ps -ef | head -2
UID   PID  PPID  C STIME TTY          TIME CMD
root    1     0  0 00:00 ?        00:00:02 /sbin/init
```

#### 해석

- `PID/PPID`: 프로세스/부모 PID
- `C`: CPU 사용률(짧은 구간)
- `STIME`: 시작 시간, `TIME`: 누적 CPU 시간
- `TTY`: 연결된 터미널(`?`는 없음), `CMD`: 실행 명령

#### STAT 예시

```text
$ ps aux | head -3
USER   PID %CPU %MEM VSZ   RSS TTY STAT START   TIME COMMAND
root     1  0.0  0.1  ...  ?   Ss   00:00  0:02 /sbin/init
```

- `S`(sleeping), `R`(running), `D`(uninterruptible), `Z`(zombie), 접미 `s`(세션리더), `+`(포그라운드)

용어 정리(ps)

- VSZ/RSS: 가상메모리/실거주 메모리(KiB)
- TTY: 연결 터미널(데몬은 `?`), CMD: 실행 명령 전체
- pgrep/pkill: 이름으로 PID 조회/종료, pstree: 트리 보기

#### 핵심 포인트

- 스냅샷은 `ps`, 실시간은 `top/htop`으로 관찰
- STAT 필드로 상태 해석, `pgrep/pkill`로 신속 제어
- 상위 사용량은 `ps aux --sort=-%cpu|- %mem`

#### 핵심 포인트

- 스냅샷은 `ps`, 실시간은 `top/htop`으로 관찰
- STAT 필드로 상태 해석, `pgrep/pkill`로 신속 제어
- 상위 사용량은 `ps aux --sort=-%cpu|- %mem`

## 5. top 명령어 요약

- 실시간 시스템 상태(CPU/메모리/프로세스) 모니터링
- 상단: uptime/users/load average, CPU(us/sy/id/wa), 메모리(total/used/free/cache)
- 단축키: q 종료, P/M 정렬, k 종료, 1 코어별 표시, h 도움말

#### 예시

```bash
top -o %CPU     # CPU 사용률 기준 정렬
top -o %MEM     # 메모리 사용률 기준 정렬
```

#### 예시 화면

```text
top - 00:10:00 up 10 days,  2 users,  load average: 0.12, 0.34, 0.56
Tasks: 120 total,   1 running, 119 sleeping,   0 stopped,   0 zombie
%Cpu(s):  2.0 us,  1.0 sy,  0.0 ni, 96.5 id,  0.3 wa,  0.0 hi, 0.2 si, 0.0 st
```

#### 해석

- load average: 1/5/15분 평균 부하(코어 수와 비교)
- Tasks: 실행/대기/좀비 수
- %Cpu(s): `us`(유저), `sy`(커널), `id`(유휴), `wa`(I/O 대기)
- Mem: 사용/여유/캐시 메모리(캐시는 필요 시 회수됨)

용어 정리(top)

- load average: 실행/대기 태스크 평균 수(코어 수와 비교)
- us/sy/id/wa: 유저/커널/유휴/I-O대기 CPU 비율
- k: 프로세스 종료(기본 SIGTERM 15), 1: 코어별 표시

#### 핵심 포인트

- load average를 코어 수와 비교(과부하 판단)
- `P/M` 정렬·`1` 코어별 표시·`k` 종료 등 단축키 활용
- idle 낮고 wa 높으면 I/O 병목 의심

#### 핵심 포인트

- load average를 코어 수와 비교(과부하 판단)
- `P/M` 정렬·`1` 코어별 표시·`k` 종료 등 단축키 활용
- idle 낮고 wa 높으면 I/O 병목 의심

## 6. uptime 명령어 정리

- 시스템 가동 시간과 부하(load average)를 간단히 확인
- 해석: 코어 수와 load average 비교(코어 수보다 크면 과부하 가능)

#### 예시

```bash
uptime
# 14:35:22 up 10 days,  3:22,  2 users,  load average: 0.12, 0.34, 0.56
```

해석 포인트

- up: 가동 시간(최근 재부팅 여부 파악)
- users: 로그인 사용자 수(ssh/tty)
- load average: 코어 수 기준으로 1.0=코어 1개 100% 사용과 같음

#### 핵심 포인트

- 장시간 up은 안정성 지표, 짧으면 최근 재부팅
- load 1/5/15로 순간/지속 부하 비교
- CPU 코어 수 대비 적정 부하인지 판단

#### 핵심 포인트

- 장시간 up은 안정성 지표, 짧으면 최근 재부팅
- load 1/5/15로 순간/지속 부하 비교
- CPU 코어 수 대비 적정 부하인지 판단

연결 개념(tracepath/mtr/tcpdump)

- tracepath: 경로 MTU와 홉을 자동 추정(PMTUD 진단)
- mtr: ping+traceroute 결합으로 지연/손실을 시간축으로 관찰
- tcpdump: 패킷 캡처로 DNS/TCP/ICMP 등 실제 트래픽 확인

## 7. 리눅스 시그널 정리

- 프로세스 간 비동기 이벤트 전달(종료/중단/재개 등)
- 주요 시그널: `SIGINT(2)`, `SIGTERM(15)`, `SIGKILL(9)`, `SIGHUP(1)`, `SIGSTOP/SIGTSTP/SIGCONT`

#### 예시

```bash
kill -15 <PID>        # 정상 종료 요청
kill -9  <PID>        # 강제 종료(잡을 수 없음)
pkill -9 nginx        # 이름으로 종료
kill -l               # 시그널 목록
```

#### 예시 출력

```text
$ kill -l
 1) SIGHUP  2) SIGINT  3) SIGQUIT  9) SIGKILL  15) SIGTERM ...
```

#### 해석

- `SIGTERM`: 정상 종료 요청(정리 기회 제공) → 우선 사용 권장
- `SIGKILL`: 즉시 종료(핸들러 개입 불가) → 마지막 수단
- `SIGINT`: Ctrl+C, `SIGHUP`: 설정 재적용 등에 사용

#### 핵심 포인트

- 종료는 `SIGTERM` 우선, 실패 시 `SIGKILL`
- 포그라운드 제어: `Ctrl+C`(INT), `Ctrl+Z`(TSTP) → `fg/bg`
- 데몬 설정 재적용: `SIGHUP`

#### 핵심 포인트

- 종료는 `SIGTERM` 우선, 실패 시 `SIGKILL`
- 포그라운드 제어: `Ctrl+C`(INT), `Ctrl+Z`(TSTP) → `fg/bg`
- 데몬 설정 재적용: `SIGHUP`

## 8. 패키지 관리: apt

- Debian/Ubuntu 계열 패키지 관리자. 설치/업데이트/삭제/검색
- 기본: `sudo apt update`(목록 갱신) → `sudo apt upgrade`(업그레이드)
- 설치/삭제: `sudo apt install <pkg>`, `sudo apt remove <pkg>`, `sudo apt purge <pkg>`
- 검색/정보: `apt search <pkg>`, `apt show <pkg>`, `apt list --installed`, `apt autoremove`

#### 예시

```bash
sudo apt update && sudo apt install vim
apt search nginx
sudo apt autoremove
```

#### 예시 출력

```text
$ sudo apt update
Hit:1 http://archive.ubuntu.com/ubuntu noble InRelease
Get:2 http://security.ubuntu.com/ubuntu noble-security InRelease [110 kB]
Reading package lists... Done
Building dependency tree... Done
```

#### 해석

- `Hit/Get`: 저장소 접속 성공 및 인덱스 수신
- `Reading package lists... Done`: 목록 갱신 완료

#### 설치 예시

```text
$ sudo apt install vim
Need to get 1,234 kB of archives.
After this operation, 3,456 kB of additional disk space will be used.
Do you want to continue? [Y/n]
```

- `Need to get`: 다운로드 예정 용량
- `After this operation`: 설치 후 추가 점유 용량
- `Y/n`: 의존성 포함 설치 진행 여부 확인

#### 핵심 포인트

- `update`는 목록 갱신, `upgrade`는 설치된 패키지 갱신
- `remove` vs `purge`: 설정 파일 삭제 여부 차이
- `autoremove`로 불필요 의존성 정리

---

## 9. 고급 네트워크 진단: mtr / tracepath / tcpdump

### mtr (연속 경로 품질 측정)

```bash
mtr -rwzc 100 example.com          # 100회 측정, 요약 보고서
mtr --tcp -P 443 -rwzc 50 host     # TCP 443 기준 경로 품질
```

- 해석: 각 홉별 `Loss%`(손실률)과 `Avg/Best/Worst` 지연. 특정 홉 이후 손실/지연 급증 지점이 병목 후보

#### 용어 정리(mtr)

- Loss%: 각 홉에서의 응답 누락 비율(패킷 손실)
- Avg/Best/Worst/StDev: 평균/최소/최대/표준편차(지터 지표)

### tracepath (PMTU 진단)

```bash
tracepath -n example.com
```

- 해석: 홉과 함께 `pmtu 1500` 등 경로 MTU 표시. 일부 구간에서 MTU 축소/프래그 필요 메시지 확인 가능

#### 용어 정리(PMTU)

- MTU: 한 링크에서 전달 가능한 최대 프레임/패킷 크기
- PMTU: 경로 전체에서 허용되는 최소 MTU(가장 작은 MTU)
- MSS: TCP 페이로드 최대 크기(MTU에서 헤더 제외)
- Fragmentation(조각화): MTU 초과 패킷을 나눠 전송(IPv6는 송신지 조각만 허용)
- ICMP PTB: Packet Too Big 메시지. PMTUD에 필수(차단 시 경로 문제 발생)

### tcpdump (패킷 캡처)

```bash
sudo tcpdump -ni any port 53 -vvv                 # DNS
sudo tcpdump -ni any 'tcp port 443 and tcp[tcpflags]&(tcp-syn|tcp-ack)!=0'
sudo tcpdump -ni any icmp or icmp6                # ICMP 오류/PMTU
```

- 해석: DNS 응답코드(NOERROR/NXDOMAIN), TCP 핸드셰이크(SYN/ACK), ICMP Frag Needed 등 오류 신호로 원인 추적

#### 용어 정리(TCP/ICMP)

- 패킷/프레임/세그먼트: IP/L2/TCP 전송 단위
- TCP 플래그: SYN(연결 시작)/ACK(확인)/FIN(종료)/RST(리셋)
- 5-튜플: 출발지/목적지 IP, 출발지/목적지 포트, 프로토콜

# 10. 네트워크 & Bash 스크립트

#### 핵심 포인트

- `ping/traceroute`로 도달성/경로, `nslookup/dig`로 DNS 확인
- `curl/wget`로 HTTP/다운로드, `netstat/ss`로 포트 상태 확인
- `jq`로 JSON 가공해 자동화 결합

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
- 언제 사용하면 좋은가:
  - REST API 호출/디버깅이 필요할 때
  - 헤더/바디를 세밀히 제어해야 할 때(`-H`, `-d`, `-X`)
  - 업로드/다운로드를 한 도구로 통합하고 싶을 때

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

#### 예시 출력

```bash
$ curl -I https://example.com
HTTP/2 200
content-type: text/html; charset=UTF-8
cache-control: max-age=604800
```

#### 해석

- 상태줄: `HTTP/2 200`은 성공 응답(정상 동작)
- 헤더: `cache-control`(캐시 정책), `server`(서버 식별), `content-type`(본문 타입) 확인
- 리다이렉트 시: `HTTP/2 301/302`와 `location:` 헤더를 확인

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
- 언제 사용하면 좋은가:
  - 대용량/대량 파일을 안정적으로 받을 때(이어받기 `-c`)
  - 사이트 자료를 통째로 수집할 때(재귀 `-r`)
  - 백그라운드에서 단순 다운로드만 할 때(`-b`)

```bash
# 단일 파일 다운로드
wget https://example.com/file.iso

# 이어받기 + 저장 경로 지정
wget -c -P ./downloads https://example.com/file.iso

# 사이트 재귀 다운로드 (주의: 트래픽/정책)
wget -r -np -k https://example.com/docs/
```

#### 예시 출력

```text
--2024-09-12--  https://example.com/file.iso
Resolving example.com (example.com)... 93.184.216.34
HTTP request sent, awaiting response... 200 OK
Length: 1048576 (1.0M) [application/octet-stream]
Saving to: ‘file.iso’

file.iso      12%[====>       ] 128,000   512KB/s    ETA 00:01
```

#### 해석

- `Resolving`: DNS 해석 성공 여부 확인
- `200 OK`/`Length`: 서버 응답 상태, 예상 바이트 수
- 진행률 바: 현재 진행 퍼센트, 속도, 남은 시간(ETA)

### 1.3 nslookup & dig

#### nslookup

- 도메인 ↔ IP 매핑 확인
- MX, NS 등 특정 레코드 조회
- 빠른 확인용
- 언제 사용하면 좋은가:
  - 간단히 도메인→IP 매핑만 빨리 확인할 때
  - 시스템 기본 리졸버 경유 결과를 보고 싶을 때

```bash
nslookup example.com
nslookup -type=MX example.com
```

#### 예시 출력

```text
Server: 	127.0.0.11
Address:	127.0.0.11#53

Non-authoritative answer:
Name:   example.com
Address: 93.184.216.34
```

#### 해석

- `Server/Address`: 사용된 리졸버
- `Non-authoritative`: 재귀/캐시 서버 응답(권한 서버 아님)
- `Address`: 질의한 A 레코드 결과

#### dig

- `nslookup`보다 상세하고 유연
- `+short`, `+trace`로 간결 출력·경로 추적 가능
- 권한 네임서버, TTL, 전파 지연 진단에 유리
- 언제 사용하면 좋은가:
  - 특정 레코드/네임서버/옵션을 세밀히 제어할 때
  - 전파 상황 추적(`+trace`), 짧은 출력(`+short`)이 필요할 때

```bash
dig +short example.com
dig +trace example.com
dig MX example.com
```

#### 예시 출력

```text
$ dig example.com A +noall +answer
example.com.	86400	IN	A	93.184.216.34

$ dig +trace example.com | sed -n '1,8p'
; <<>> DiG 9.18 <<>> +trace example.com
.; ->  a.root-servers.net. ...
.com. -> a.gtld-servers.net. ...
example.com. -> 93.184.216.34
```

#### 해석

- ANSWER: `이름 TTL 클래스 타입 값` 순서, TTL로 캐시 잔여시간 파악
- `+trace`: 루트→TLD→권한 서버 위임 경로 확인(전파/권한 문제 진단)

#### 용어 정리(DNS)

- 권한 DNS vs 재귀 DNS: 권한은 정답 보유, 재귀는 대신 조회·캐시 제공
- 상태 코드: NOERROR(정상), NXDOMAIN(이름 없음), SERVFAIL(서버 오류)
- TTL: 캐시 유지 시간(전파 지연에 영향)

- 활용:
  - DNS 오류 진단, 외부/내부 DNS 응답 비교
  - 메일 문제 시 `MX`/`TXT` 레코드 확인

### 1.4 NTP & chronyd

- NTP(Network Time Protocol): 네트워크 내 시스템 시계 동기화
- 원자시계, GPS 기반 서버와 연동
- `chronyd`: `ntpd`의 경량 대체제
  - 가상화·불안정 네트워크에 최적화, 빠른 수렴/안정성
- 활용: 로그·트랜잭션 타임스탬프 일관성, 분산 시스템 시간 오차 최소화
- 언제 사용하면 좋은가:
  - 분산 시스템/로그 타임스탬프 정합성이 중요할 때
  - VM/클라우드 환경에서 시간 드리프트를 줄여야 할 때

```bash
# chrony 상태 확인
chronyc tracking
chronyc sources -v
```

#### 예시 출력

```text
$ chronyc tracking
Reference ID    : 1.1.1.1 (cloudflare)
Stratum         : 3
System time     : 0.000123456 seconds fast
Last offset     : -0.000001234 seconds
RMS offset      : 0.000002000 seconds
```

#### 해석

- Stratum: 시간 계층(낮을수록 원천에 가까움). 1=원자시계/GPS에 근접
- System time/offset: 현재 시계 오차. 절대값이 커지면 시계 드리프트 의심

### 1.5 ping

- 원리: ICMP Echo Request/Reply로 응답 시간(RTT) 측정
- 활용: 연결 확인, 지연·패킷 손실 탐지
- 주요 옵션:
  - `-c <count>`: 지정 횟수만 실행
  - `-i <interval>`: 요청 간격 조정
  - `-W <timeout>`: 응답 대기 시간
- 출력 읽기: RTT(`time=ms`), TTL(경로 홉 수 간접 추정)
- 언제 사용하면 좋은가:
  - 네트워크 도달성/기본 지연을 빠르게 볼 때
  - 간헐적 패킷 손실 여부를 가볍게 체크할 때

```bash
ping -c 4 -i 0.2 -W 2 example.com
```

#### 예시 출력

```text
PING example.com (93.184.216.34) 56(84) bytes of data.
64 bytes from 93.184.216.34: icmp_seq=1 ttl=56 time=12.3 ms
64 bytes from 93.184.216.34: icmp_seq=2 ttl=56 time=12.5 ms

--- example.com ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1003ms
rtt min/avg/max/mdev = 12.300/12.400/12.500/0.100 ms
```

#### 해석

- 본문: 각 응답의 `ttl`(경로 특성 간접 지표), `time`(왕복 지연)
- 통계: 손실률(패킷 드롭 여부), 평균 RTT/지터 확인

#### 용어 정리(핑/ICMP)

- 패킷(Packet): IP 계층의 데이터 조각(프레임/L2, 세그먼트/TCP, 데이터그램/UDP와 구분)
- ICMP: 제어/오류 메시지(핑 Echo, Time Exceeded 등). 차단 시 진단이 어려움
- RTT: 왕복 지연(ms), 지터: 지연 변동성(표준편차로 추정)
- 대역폭 vs 지연: 대역폭은 용량, 지연은 왕복 시간(서로 다른 지표)

### 1.6 traceroute

- 원리: TTL을 1부터 늘려 각 라우터 추적 → ICMP Time Exceeded로 홉 확인
- 활용: 병목 위치 확인, 손실 구간 식별, 우회/루프 탐지
- 주요 옵션: `-n`(IP만 표시), `-I`(ICMP), `-T`(TCP)
- 언제 사용하면 좋은가:
  - 어디서 경로가 끊기/우회되는지 확인할 때
  - 특정 프로토콜로 경로 특성을 보고 싶을 때(`-I`, `-T`)

```bash
traceroute -n example.com
traceroute -I example.com
traceroute -T example.com
```

#### 예시 출력

```text
traceroute to example.com (93.184.216.34), 30 hops max
 1  172.17.0.1      0.5 ms  0.4 ms  0.4 ms
 2  10.0.0.1        2.1 ms  2.3 ms  2.0 ms
 3  93.184.216.34  12.3 ms 12.5 ms 12.4 ms
```

#### 해석

- 첫 열: 홉 번호(경유 라우터 순서)
- 각 열: 세 번의 측정 RTT(ms). `*`는 타임아웃/ICMP 차단 가능성

#### 용어 정리(경로/홉)

- 홉(Hop): 패킷이 거치는 라우터/게이트웨이 한 지점
- TTL/Hop Limit: 지날 수 있는 최대 홉 수(0이 되면 폐기, ICMP Time Exceeded 반환)
- 라우팅: 목적지까지 다음 홉을 결정(최장일치 규칙으로 라우팅 테이블 조회)

### 1.7 netstat

- 용도: 네트워크 연결, 라우팅 테이블, 인터페이스 통계 확인
- 주요 옵션: `-a`(모두), `-t`(TCP), `-u`(UDP), `-p`(PID/프로그램), `-r`(라우팅), `-i`(인터페이스)
- 상태: `LISTEN`, `ESTABLISHED`, `TIME_WAIT`, `CLOSE_WAIT`
- 활용: 열린 포트/소켓 추적, 서버 트래픽 모니터링
- 언제 사용하면 좋은가:
  - 어떤 서비스가 어떤 포트를 듣는지 확인할 때
  - 연결 상태(ESTABLISHED/LISTEN 등)를 점검할 때
  - 참고: 최신 환경에서는 `ss` 사용 권장

```bash
netstat -tulnp
netstat -anp | grep LISTEN
```

#### 예시 출력

```text
Proto Recv-Q Send-Q Local Address   Foreign Address State   PID/Program name
tcp        0      0 0.0.0.0:22      0.0.0.0:*       LISTEN  27/sshd
udp        0      0 127.0.0.1:53    0.0.0.0:*               55/dnsmasq
```

#### 해석

- `Local Address`: 바인딩 IP:포트(0.0.0.0은 모든 인터페이스)
- `State`: LISTEN=수신 대기, ESTABLISHED=연결 성립
- `PID/Program`: 해당 포트를 점유한 프로세스 확인

#### 용어 정리(소켓)

- LISTEN/ESTABLISHED/TIME_WAIT/CLOSE_WAIT: 소켓의 주요 상태(수신 대기/연결 성립/종료 대기/상대 종료 대기)
- Local/Foreign Address: 로컬/원격 IP:포트(127.0.0.1은 루프백, 0.0.0.0은 모든 인터페이스)

### 1.8 jq

- 용도: JSON 데이터 파싱·필터링·가공
- 기본 필터: `.`(전체), `.key`(키), `[]`(배열), `|`(체이닝)
- 주요 옵션: `-r`(raw), `-s`(배열 병합), `-c`(compact)
- 활용: API 응답 필터링, 로그 JSON 파싱, 스크립트 자동화
- 언제 사용하면 좋은가:
  - 쉘에서 JSON을 빠르게 필터/변환할 때
  - `curl`/`kubectl`/`aws` 등 출력 가공이 필요할 때

```bash
echo '{"a":1,"b":2}' | jq '.a'

# 배열에서 id만 추출 (raw 출력)
jq -r '.items[] | .id' data.json
```

#### 예시 출력

```bash
$ echo '{"a":1,"b":[{"id":10},{"id":20}]}' | jq -r '.b[] | .id'
10
20
```

#### 해석

- `.b[] | .id`: 배열 각 원소에서 `id` 키만 추출
- `-r`: 따옴표 없는 원시 문자열 출력(스크립트 파이프에 유리)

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

## 3장. 네트워크 명령어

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

#### 핵심 포인트

- `ls -l` 첫 글자로 파일 타입 식별(일반/디렉토리/링크 등)
- 권한·링크 수·소유자·크기·수정시각 확인으로 빠른 상태 파악
- 링크 대상(`->`)은 심볼릭 링크의 실제 경로

#### 핵심 포인트

- 하드 링크는 inode 공유(내용 동일), 심볼릭은 경로 참조(원본 삭제 시 깨짐)
- `ls -li`로 inode/링크 수 확인, `mtime/ctime/atime` 구분
- 백업/복구/디스크 정리 시 링크 타입 이해는 필수
- overlay: 도커 컨테이너 파일시스템 타입 중 하나

#### 핵심 포인트

- `du`는 경로별 실제 사용량, `df`는 파일시스템 전체 용량/잔여
- 루트(`/`) 가득 참 → 서비스 전반 영향, 큰 경로는 `du -sh * | sort -h`로 탐색
- inode 고갈은 `df -i`로 확인(파일 수 과다 시 발생)
