## 네트워크 & Bash 실습 가이드 (Docker 환경)

`Dockerfile`, `docker-compose.yml`로 Ubuntu 컨테이너를 띄우고, 그 위에서 네트워크 명령어와 Bash 스크립트를 실습하는 순서를 제공합니다.

## 0. 사전 준비

- Docker와 Docker Compose가 로컬에 설치되어 있어야 합니다.

## 1. 실습 환경 기동

```bash
# 프로젝트 루트에서 실행
cd study

# 컨테이너 빌드 및 기동
docker compose up -d --build

# 선택사항
- ssh-keygen -R '[127.0.0.1]:2222' && ssh ubuntu@127.0.0.1 -p 2222
# 컨테이너 상태 확인
docker compose ps

# 컨테이너 ID 변수로 저장(편의)
CID=$(docker compose ps -q ubuntu)
echo $CID
```

- 접속 방법
  - 방법 A: 직접 접속(권장) → `docker exec`
    ```bash
    docker exec -it $CID bash
    ```
  - 방법 B: SSH 접속 (호스트 2222 → 컨테이너 22)
    ```bash
    ssh ubuntu@127.0.0.1 -p 2222   # 비밀번호: password
    ```

## 2. 기본 네트워크 확인

```bash
# IP/인터페이스 확인
ifconfig   # 또는 ip addr (iproute2 설치 시)

# 라우팅 테이블
ip route

# DNS 리졸버 설정 확인
cat /etc/resolv.conf
```

- 무엇을 보나
  - `ip addr`: 인터페이스명(예: `eth0`), `inet` IPv4/`inet6` IPv6 주소, `state UP/DOWN` 확인.
  - `ip route`: `default via <GW>` 기본 게이트웨이, 특정 대역에 대한 정적/동적 라우트.
  - `resolv.conf`: `nameserver` 리졸버 IP, `search` 도메인 서픽스.
- 해석 팁

  - 기본 게이트웨이가 없거나 인터페이스가 `DOWN`이면 외부 통신 불가.
  - `resolv.conf`의 리졸버에 ping이 안 되면 이름 해석 실패 가능성↑.

- ip 명령이 없을 때
  - 컨테이너/환경에 `iproute2`가 설치되어 있지 않으면 `ip addr` 사용 시 `command not found`가 나올 수 있습니다.
  - 해결: 컨테이너 내부에서 아래를 실행하거나 이미지를 재빌드하세요.
    ```bash
    apt-get update && apt-get install -y iproute2
    ```

## 3. 연결성 테스트: ping / traceroute

```bash
# 외부 네트워크 연결 여부
ping -c 4 1.1.1.1

# DNS 이름 기준 연결 지연
ping -c 4 example.com

# 경로 추적(어느 홉에서 지연/손실?)
traceroute -n example.com
```

- 용어 정리

  - 홉(Hop) 번호: 패킷이 거치는 라우터/게이트웨이의 순번. `traceroute`는 TTL을 1부터 늘려가며 각 홉의 응답을 표시하고, 첫 홉은 보통 기본 게이트웨이입니다.
  - RTT(Round-Trip Time): 요청을 보내고 응답을 받기까지의 왕복 지연 시간(ms). 평균 RTT는 기본 지연선, 표준편차는 지터(변동성)를 가늠하는 지표입니다.
  - ICMP(Internet Control Message Protocol): 네트워크 제어/오류 통지용 프로토콜. `ping`의 Echo Request/Reply와 `traceroute`의 Time Exceeded 응답에 사용됩니다. 방화벽에서 차단되면 `*`로 표시되거나 응답이 없을 수 있습니다.

- ping이란?
  - ICMP Echo로 왕복 지연(RTT)과 손실률을 측정. 네트워크 도달성 1차 확인 용도.
  - 예시 해석: `64 bytes from 1.1.1.1: icmp_seq=1 ttl=57 time=12.3 ms`
    - `ttl`: 상대 경로 홉 수의 간접 지표(절대적 아님), `time`: 왕복 지연(ms).
  - 종합 통계: `4 packets transmitted, 4 received, 0% packet loss, time ...` → 손실률과 평균/표준편차(`rtt min/avg/max/mdev`).
- traceroute란?
  - TTL을 1씩 늘려가며 경로 상 라우터를 식별. 각 홉의 응답 지연을 3회 기본 측정.
  - 출력 해석: `1  172.17.0.1  0.5 ms  0.4 ms  0.4 ms`
    - 첫 열=홉 번호, IP/호스트명, 세 번의 측정 RTT. `*`는 타임아웃/ICMP 차단.
  - 유의: 비대칭 라우팅, ICMP 차단 환경에서는 일부 홉이 보이지 않거나 RTT가 실제와 다를 수 있음.

## 4. DNS: nslookup / dig

```bash
# 빠른 확인(nslookup)
nslookup example.com
nslookup -type=MX example.com

# 상세 제어(dig)
dig +short A example.com
dig +trace example.com
dig MX example.com
```

- 비교 실습

  - 내부 리졸버 vs 퍼블릭 리졸버

    ```bash
    # /etc/resolv.conf의 기본 리졸버 사용
    dig A example.com +short

    # Cloudflare 리졸버로 직접 질의
    dig @1.1.1.1 A example.com +short
    ```

### 도커 내장 DNS(127.0.0.11)와 ndots

- 127.0.0.11: 도커가 컨테이너 내부에 제공하는 DNS 스텁
  - 컨테이너의 질의를 받아 호스트 DNS로 포워딩하고, 동일 네트워크 서비스명 해석(라운드로빈)을 제공합니다.
  - 확인 예시:
    ```bash
    cat /etc/resolv.conf
    dig @127.0.0.11 example.com A +short
    getent hosts <서비스명>   # 예: getent hosts ubuntu
    ```
- ndots 옵션(glibc 리졸버)
  - 규칙: 이름의 점(.)이 N개 이상이면 절대 이름 먼저 조회, 실패 시 search 도메인 붙여 재시도.
  - `ndots:0`이면 점이 없어도 절대 이름을 우선 조회(짧은 서비스명 해석에 유리).
  - 비교: 일반 리눅스 `ndots:1`, 쿠버네티스 `ndots:5`는 search 재시도가 많아 지연이 늘 수 있음.
- Compose에서 제어
  - 고정 DNS: `dns: [1.1.1.1, 8.8.8.8]`
  - 검색 도메인: `dns_search: [corp.local]`
  - 서비스명 해석은 같은 네트워크에서만 동작. 네트워크가 다르면 `extra_hosts` 또는 외부 DNS 필요.
- 트러블슈팅

  - 내장 DNS로 직접 질의: `dig @127.0.0.11 example.com`
  - 서비스명 미해석: 컨테이너가 동일 compose 네트워크인지, 서비스명 정확한지 확인
  - 반복 지연: `ndots`/`search` 조합으로 재시도 증가 가능 → 필요 시 조정

- nslookup 해석
  - `Server:`/`Address:`: 사용된 리졸버. `Non-authoritative answer:`는 캐시/재귀 리졸버 응답임을 의미.
  - 출력 하단의 `Name:` 아래가 실제 레코드 값(A, MX 등).
- dig 해석
  - 헤더 `status: NOERROR`(정상), `NXDOMAIN`(존재 안 함), `SERVFAIL`(서버 오류) 등 상태 확인.
  - ANSWER 섹션: `이름 TTL 클래스 타입 값` 순. `+short`는 값만 간결 출력.
  - `+trace`: 루트→TLD→권한서버로 이어지는 위임 과정을 단계별 표시.

## 5. HTTP 테스트: curl / wget

```bash
# HTTP 헤더만 확인(상태/서버/리다이렉트 등)
curl -I https://example.com

# JSON API 호출 후 jq로 필터
curl -s https://httpbin.org/json | jq '.slideshow.title'

# 파일 다운로드
aaa_url="https://speed.hetzner.de/100MB.bin"
wget -c -P /tmp "$aaa_url"   # 이어받기 + 저장 경로 지정
ls -lh /tmp/100MB.bin
```

- curl 해석
  - `-I`는 헤더만: `HTTP/2 200`, `location:`, `server:`, `content-type`, `content-length` 등을 통해 상태/리다이렉트/캐시 정책 파악.
  - `-v` 사용 시 요청/응답 헤더, TLS 협상 정보까지 출력되어 트러블슈팅에 유용.
- wget 해석
  - 진행률 바: 퍼센트/다운로드 크기/속도/ETA. `-c` 사용 시 재시도 시점부터 이어받기.
- jq 해석
  - 파이프라인으로 JSON에서 특정 키를 추출/변환. 예시: `.slideshow.title` → 문자열만 출력.

## 6. 포트/연결 상태: netstat(ss)

```bash
# 리스닝 소켓과 프로세스
netstat -tulnp | head -n 20

# 확장: ss로 동일 확인
ss -tulnp | head -n 20 || true   # ss가 없다면 무시
```

- 무엇을 보나
  - 열(컬럼): `Proto`(tcp/udp), `Local Address`(IP:포트), `Foreign Address`(상대측), `State`(LISTEN/ESTABLISHED 등), `PID/Program name`.
  - LISTEN: 서버가 해당 포트를 수신 대기. ESTABLISHED: 연결 성립 상태.
- 해석 팁
  - 예상 포트가 LISTEN이 아니면 서비스 미동작/바인딩 실패 의심.
  - 외부 접속 이슈 시 방화벽/포트 포워딩/바인딩 IP(127.0.0.1 vs 0.0.0.0) 확인.

## 7. Bash 미니 실습: 간단한 모니터 스크립트

```bash
# 파일: /root/netcheck.sh
cat > /root/netcheck.sh << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
HOSTS=(1.1.1.1 example.com)
LOG=/var/log/netcheck.log
{
  echo "=== $(date '+%F %T') ==="
  for h in "${HOSTS[@]}"; do
    if ping -c 1 -W 2 "$h" >/dev/null 2>&1; then
      echo "OK  : $h reachable"
    else
      echo "FAIL: $h unreachable"
    fi
  done
} | tee -a "$LOG"
EOF
chmod +x /root/netcheck.sh

# 스크립트 실행
/root/netcheck.sh

# 크론에 1분 주기로 등록(컨테이너 내부)
( crontab -l 2>/dev/null; echo "* * * * * /root/netcheck.sh" ) | crontab -
crontab -l
```

- 로그 확인: `tail -f /var/log/netcheck.log`

- 스크립트 설명/해석
  - 대상 호스트 배열을 순회하며 1회 ping 성공 여부를 로그에 기록.
  - `OK`/`FAIL` 비율과 시간대를 보면 간헐적 단절/지연 패턴 파악 가능.
  - 크론 등록 시 컨테이너가 재시작되어도 1분마다 지속적으로 기록됨.

## 8. 트러블슈팅 확장(tcpdump)

```bash
# DNS 트래픽 관찰(포트 53)
sudo tcpdump -ni any port 53 -vvv

# ICMP 확인(네트워크 오류/MTU 문제 등)
sudo tcpdump -ni any icmp or icmp6
```

- 무엇을 보나
  - 각 라인의 타임스탬프, 인터페이스, 프로토콜, 플래그(SYN/ACK/FIN), 길이, 5-튜플(출발지/목적지 IP:포트).
  - DNS 캡처에서는 질의 타입(A/AAAA/MX), 응답 코드(NOERROR/NXDOMAIN) 확인.
- 유의
  - 관리자 권한이 필요할 수 있음. 민감 정보가 포함될 수 있으므로 캡처 범위를 최소화(`port`, `host` 필터)하세요.

## 9. 종료/정리

```bash
# 컨테이너에서 나와서 실행
exit  # (docker exec로 들어갔다면 컨테이너 셸 종료)

# compose 종료 및 리소스 정리
cd study
docker compose down -v
```

## 참고

- 네트워크 상황/방화벽에 따라 외부 접근이 제한될 수 있습니다.

### SSH 연결 오류: "REMOTE HOST IDENTIFICATION HAS CHANGED!"

- 원인: 컨테이너를 재빌드하면 SSH 호스트 키가 매번 바뀌어, 로컬 `known_hosts`의 기존 지문과 불일치 경고가 납니다(보안상 정상 동작).
- 안전 조치(지문 확인 후 갱신 권장):

```bash
# 컨테이너 ID 확인
CID=$(docker compose ps -q ubuntu)

# 컨테이너 내부 ED25519 호스트키 지문(SHA256) 확인
docker exec -it "$CID" ssh-keygen -l -E sha256 -f /etc/ssh/ssh_host_ed25519_key.pub

# macOS 로컬 known_hosts에서 포트 2222 항목 제거
ssh-keygen -R '[127.0.0.1]:2222'

# 재접속 후 새 지문을 확인하고 수락
ssh ubuntu@127.0.0.1 -p 2222
```

- 빠른 조치(지문 확인 생략 — 로컬 실습 환경에서만):

```bash
ssh-keygen -R '[127.0.0.1]:2222' && ssh ubuntu@127.0.0.1 -p 2222
```

- 팁: `~/.ssh/config`에 호스트 별칭을 두고 최초 연결 시 자동 등록하도록 설정할 수 있습니다(신뢰 가능한 로컬 실습에서만).

```sshconfig
Host docker-ubuntu
  HostName 127.0.0.1
  Port 2222
  User ubuntu
  StrictHostKeyChecking accept-new
```

## 용어 사전

- 인터페이스(interface): 네트워크 연결 단위(예: `eth0`, `lo`).
- `inet`/`inet6`: 인터페이스에 설정된 IPv4/IPv6 주소 항목.
- 기본 게이트웨이(default gateway): 외부 네트워크로 나갈 때 통상 첫 번째 경유지 라우터.
- 리졸버(resolver): 도메인 이름을 IP로 변환해 주는 DNS 클라이언트/서버(보통 `nameserver` 항목으로 지정).
- `nameserver`: DNS 질의를 위임할 서버의 IP를 지정하는 `resolv.conf` 항목.
- `search` 도메인: 짧은 호스트명을 질의할 때 자동으로 붙일 도메인 접미사.
- TTL(Time To Live): 캐시/패킷의 유효 시간. DNS에서는 레코드 캐시 시간, IP 헤더에서는 홉을 지날 때마다 1씩 감소하는 카운터.
- 홉(Hop): 패킷이 경유하는 라우터/게이트웨이 한 지점. `traceroute`가 표시하는 번호가 홉 번호.
- RTT(Round-Trip Time): 요청→응답까지의 왕복 지연 시간(ms). 평균은 기본 지연선, 분산은 지터(변동성)의 지표.
- ICMP: 네트워크 제어/오류 메시지용 프로토콜. `ping`/`traceroute` 동작에 핵심.
- nslookup: 시스템 리졸버 경유로 간단한 DNS 조회를 하는 도구(빠른 확인용).
- dig: 권한 서버/옵션을 세밀히 제어하며 DNS를 조회하는 도구(전파 확인, 상태 코드, TTL 등 진단에 유리).
- DNS 상태 코드: `NOERROR`(정상), `NXDOMAIN`(이름 없음), `SERVFAIL`(서버 오류) 등.
- DNS 레코드: `A`(IPv4), `AAAA`(IPv6), `MX`(메일), `NS`(네임서버), `CNAME`(별칭), `TXT`(텍스트/인증 정보).
- HTTP 상태 코드: 2xx(성공), 3xx(리다이렉트), 4xx(클라이언트 오류), 5xx(서버 오류).
- HTTP 헤더 예: `Location`(리다이렉트 대상), `Server`(서버 식별), `Content-Type`/`Content-Length`(본문 정보), `Cache-Control`(캐시 정책).
- 소켓 상태: `LISTEN`(수신 대기), `ESTABLISHED`(연결 수립), `TIME_WAIT`/`CLOSE_WAIT`(종료 과정 중 상태).
- Local/Foreign Address: 로컬/원격 IP:포트. `0.0.0.0`은 모든 인터페이스 바인딩, `127.0.0.1`은 루프백 전용.
- PID/Program name: 해당 소켓을 연 프로세스 식별자/이름.
- tcpdump 5-튜플: 출발지 IP:포트, 목적지 IP:포트, 프로토콜. 플래그 `SYN/ACK/FIN/RST` 등으로 상태 해석.
- 크론(cron): 시간 기반 작업 스케줄러. `* * * * *`는 분/시/일/월/요일 순.
- `set -euo pipefail`: Bash 안전 옵션. 에러 시 즉시 종료(-e), 미정의 변수 사용 금지(-u), 파이프라인 실패 감지(pipefail).
- `tee`: 표준출력을 파일에 저장하면서 동시에 화면에도 출력.
