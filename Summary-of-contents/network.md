## 네트워크 기본 개념 정리

## 용어 사전 (네트워크 핵심)

- `패킷(Packet)`: L3(IP) 단위의 데이터 조각. L2에서는 프레임(Frame), L4(TCP)는 세그먼트(Segment), L4(UDP)는 데이터그램(Datagram)이라고 부름.
- `프레임(Frame)`: 이더넷 등 L2에서 전송되는 단위. MAC 헤더/트레일러 포함.
- `세그먼트(Segment)`: TCP L4 단위(헤더에 포트, 플래그, 시퀀스/ACK 등 포함).
- `데이터그램(Datagram)`: UDP L4 단위(연결/재전송 없음).
- `홉(Hop)`: 패킷이 거치는 라우터/게이트웨이 한 지점. `traceroute` 첫 열 번호가 홉 순번.
- `TTL/Hop Limit`: 패킷이 지날 수 있는 최대 홉 수. 홉을 지날 때마다 1씩 감소해 0이면 폐기되고 ICMP Time Exceeded가 돌아옴(IPv6는 Hop Limit 용어 사용).
- `RTT(Round-Trip Time)`: 왕복 지연 시간(ms). 평균은 지연 수준, 분산은 지터(지연 변동성) 판단에 사용.
- `MTU(Path MTU 포함)`: 한 링크에서 전달 가능한 최대 프레임/패킷 크기. Path MTU(PMTU)는 경로 전체에서 허용되는 최소 MTU. `tracepath`로 추정.
- `MSS`: TCP 세그먼트 페이로드 최대 크기(MTU에서 IP/TCP 헤더를 뺀 값). PMTU가 줄면 MSS도 작아져야 함.
- `ICMP`: 네트워크 제어/오류 메시지. 주요 타입: Echo(Echo Reply), Time Exceeded(TTL 만료), Destination Unreachable(Need to Frag/Packet Too Big). ICMP 차단은 PMTUD/진단에 악영향.
- `경로/라우팅(Route/Routing)`: 목적지까지 다음 홉을 결정하는 과정. 최장일치 규칙(Longest Prefix Match)으로 라우팅 테이블을 조회.
- `NAT`: 주소 변환. SNAT(출발지 변환)로 내부 사설 → 공인, DNAT(목적지 변환)로 포트포워딩. 사설 대역: 10/8, 172.16/12, 192.168/16.
- 대역폭(Bandwidth) vs 지연(Latency): 대역폭은 초당 처리량 용량, 지연은 왕복 시간. 처리량(Throughput)은 실제 전송 속도.
- `Anycast`: 동일 IP를 여러 위치에서 광고해 가까운 노드로 트래픽 유도(CDN/DNS 권한 서버 등).
- `소켓 상태(Socket State)`: LISTEN(수신 대기), ESTABLISHED(연결 성립), TIME_WAIT/CLOSE_WAIT(종료 과정 중 상태).
- 권한 DNS(Authoritative) vs 재귀 DNS(Recursive): 권한은 도메인에 대한 정답을 보유, 재귀는 대신 조회/캐시 제공. 응답 상태 예: NOERROR/NXDOMAIN/SERVFAIL, TTL은 캐시 유지 시간.

### 1. OSI 7계층 (네트워크를 나누는 틀)

- 정의: 네트워크 통신 과정을 7단계로 나눈 모델. 도구가 어느 계층에서 동작하는지 알면 트러블슈팅이 쉬워집니다.
- 계층별 핵심:
  1. 물리(Physical): 케이블·무선 등 전기/무선 신호 전송. 예) LAN 케이블, Wi‑Fi 전파
  2. 데이터 링크(Data Link): 동일 네트워크 내 전송, MAC 주소 사용. 예) Ethernet, Wi‑Fi
  3. 네트워크(Network): 다른 네트워크 간 전달, 라우팅. IP, ICMP. `ping`, `traceroute`
  4. 전송(Transport): 애플리케이션 간 신뢰성 전송. TCP/UDP. `netstat`, `ss`
  5. 세션(Session): 연결(세션) 생성·유지·종료
  6. 표현(Presentation): 데이터 형식 변환·압축·암호화. 예) SSL/TLS
  7. 응용(Application): 사용자 서비스. HTTP, DNS, FTP, SMTP, SSH. `nslookup`, `dig`
- 비유(택배):
  - 물리: 트럭/도로 → 신호가 지나가는 물리 경로
  - 데이터링크: 아파트 단지 내 분류
  - 네트워크: 전국 배송 라우팅
  - 전송: 기사님이 집 앞까지 안전 배송
  - 응용: 내가 택배를 받아 사용

### 2. DNS (Domain Name System)

- 역할: 사람이 읽는 도메인 ↔ IP 주소 변환 (인터넷의 전화번호부)
- 주요 레코드:
  - `A`: 도메인 → IPv4
  - `AAAA`: 도메인 → IPv6
  - `MX`: 메일 서버
  - `NS`: 네임서버
  - `TXT`: 인증/기타(SPF, DKIM 등)
- 점검 예시:

```bash
nslookup example.com
dig +short A example.com
dig MX example.com
```

#### DNSSEC (DNS Security Extensions)

- 목적: DNS 응답의 무결성과 출처 인증을 제공(서명 검증). 전송 암호화가 아니라, 레코드가 권한 있는 존에서 나온 것임을 증명.
- 핵심 개념:
  - 서명 레코드: `RRSIG`(레코드 서명), 공개키: `DNSKEY`, 체인 연결: `DS`(부모 존이 자식 존의 키 지문을 보유).
  - 신뢰 사슬(Chain of Trust): 루트(`.`) → TLD(`.com`) → 도메인(`example.com`). 각 단계가 다음 단계를 위임하면서 DS로 연결.
  - 키 분리: KSK(키서명키)와 ZSK(존서명키) 분리 운용, 주기적 롤오버 필요.
  - 음존 응답: `NSEC`/`NSEC3`로 존재하지 않는 이름/타입에 대한 증명. `NSEC3`는 존 워킹 완화.
- 검증 동작:
  - 리졸버가 검증 시 `AD`(Authenticated Data) 비트를 세팅. `DO`(DNSSEC OK) 비트로 DNSSEC 데이터를 요청.
  - 시간 민감: 서명 만료(Validity)와 NTP 불일치 시 `SERVFAIL` 발생 가능.
- 자주 겪는 문제와 원인:
  - `DS` 불일치(레지스트라에 등록된 DS와 존의 `DNSKEY` 불일치)
  - 만료된 `RRSIG`, KSK/ZSK 롤오버 중간 단계 누락
  - 방화벽이 큰 DNS 패킷(EDNS0/UDP>512바이트) 또는 ICMP 조각 관련 신호 차단 → 응답 소실
- 점검 예시:

```bash
# DNSSEC 데이터 요청(AD 비트 확인)
dig +dnssec A example.com

# 체인 확인(루트→TLD→도메인, DS/DNSKEY)
dig DNSKEY example.com +multi +dnssec
dig DS example.com +dnssec @a.gtld-servers.net

# 검증형 툴(delv가 있으면 더 직관적)
delv example.com A
```

- 운영 팁:
  - DNSSEC 서명/키 롤오버 자동화(예: Knot, BIND with `dnssec-policy`)와 모니터링 구성
  - Anycast 권한 네임서버 운영 시 모든 노드의 키/서명 동기화 타이밍 주의
  - Split-Horizon과 병행 시 모든 뷰(view)에 일관된 서명 상태 유지 필요(아래 참고)

#### Split-Horizon DNS (내부/외부 분리 응답)

- 개념: 쿼리 소스(내부망/외부망, VPN, 특정 IP 범위)에 따라 동일한 도메인에 다른 레코드를 응답.
- 사용 사례:
  - 내부 전용 호스트에 사설 IP 제공(내부는 `10.x`, 외부는 공개 IP)
  - 지사/리전별 최적 엔드포인트 응답(접근성·지연 최적화)
- 유의점(실무 함정):
  - 캐싱 일관성: 노트북이 내부→외부망 이동 시 이전 캐시로 접속 실패 가능. TTL을 짧게 조정하고, 클라이언트 전환 시 캐시 플러시 절차 고려.
  - 리졸버 경유: 일부 앱/OS가 시스템 리졸버 대신 도메인별 자체 리졸버/DoH 사용 → 내부 응답 미적용 가능.
  - 보안/노출: 내부 존 정보가 외부로 누출되지 않도록 권한/ACL 엄격 관리. 내부 네임서버는 외부에서 재귀 금지.
  - 인증서/ACME: 내부/외부가 서로 다른 FQDN/IP를 가질 때 인증서 발급/검증(HTTP-01/DNS-01) 경로 검토 필요.
  - 이메일·정책: 내부와 외부의 `SPF`/`DKIM`/`DMARC`가 달라지지 않도록 동일 정책 유지.
- DNSSEC와의 관계:
  - 같은 존 이름을 뷰로 분리해 운영할 때, 각 뷰가 독립적으로 일관된 서명 상태를 유지해야 하며 DS 체인과 모순되지 않도록 설계.
  - 가능하면 내부 전용 존은 별도 서브도메인으로 분리(`int.example.com`)하여 운영 복잡도와 리스크 감소.
- 디버깅 팁:

```bash
# 내부 DNS 리졸버를 명시해 내부 응답 확인
dig @10.0.0.53 internal.service.example.com A +short

# 외부 퍼블릭 리졸버로 외부 응답 비교
dig @1.1.1.1 service.example.com A +short

# 클라이언트가 실제로 참조하는 리졸버 및 캐시 상태 확인
resolvectl status 2>/dev/null || cat /etc/resolv.conf
```

#### DNS 캐싱, TTL, 네거티브 캐싱

- TTL(Time To Live): 레코드가 캐시에 머무는 시간. TTL이 남아있는 동안 변경이 즉시 반영되지 않을 수 있음.
- 전파 시간 추정: 변경 직전 TTL을 충분히 낮춰둬야 함(예: 배포 24시간 전 TTL을 300s로 낮춤). 최악의 지연 ≈ 기존 TTL.
- 네거티브 캐싱: 존재하지 않는 이름/타입(NXDOMAIN/NOERROR NODATA)에 대해 SOA의 `MINIMUM` 또는 `SOA TTL`을 근거로 캐시(RFC 2308). 잘못된 삭제/오타가 생각보다 오래 지속될 수 있음.
- Stale 응답: 일부 리졸버는 `serve-stale`로 권한 서버 장애 시 만료 캐시를 임시 제공. 가용성↑, 최신성↓ 트레이드오프.
- 캐시 플러시 예시:

```bash
# systemd-resolved
resolvectl flush-caches

# macOS
sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder

# nscd (일부 리눅스)
sudo service nscd restart

# Browser 캐시도 별도로 존재(개발자 도구/시크릿 모드)
```

#### 암호화 DNS: DoT/DoH

- DoT(DNS over TLS): TCP 853/TLS로 DNS 질의 암호화. 네트워크 장비에서 853/TCP 허용 필요.
- DoH(DNS over HTTPS): 443/HTTPS로 DNS 질의 암호화. 방화벽/프록시를 우회하는 경우가 있어 기업망 정책 상 주의.
- 장점: 프라이버시, 조작 방지(중간자에 의한 변조 난이도↑). 단점: Split-Horizon/내부 정책 무시 가능, 트러블슈팅 복잡.
- 엔터프라이즈 유의점:
  - 관리형 리졸버 강제(프록시/MDM) 또는 허용 목록 기반 도입 필요.
  - 캡티브 포털 환경에서 초기 연결 지연/실패 가능.
  - DoH 우선 앱(브라우저, 일부 클라이언트)이 시스템 리졸버를 우회할 수 있음.
- 점검/설정 확인 예시:

```bash
# 활성 리졸버 및 DoT 지원 확인(시스템 전반)
resolvectl status 2>/dev/null || scutil --dns 2>/dev/null || cat /etc/resolv.conf

# DoT 핸드셰이크 단순 확인(포트 853/TLS)
openssl s_client -connect 1.1.1.1:853 -servername cloudflare-dns.com -quiet </dev/null

# 특정 리졸버로 질의 (DoH/DoT를 우회하고 서버 지정보다 우선)
dig @1.1.1.1 example.com A +short
```

### 3. IP 주소와 라우팅

- IP 주소: 네트워크에서 장치를 구분하는 주소
  - IPv4 예: `192.168.0.1`
  - IPv6 예: `2001:db8::1`
- 라우팅: 목적지까지 거칠 경로(라우터) 결정 → `traceroute`로 추적 가능
- TTL(Time To Live): 패킷이 지날 수 있는 최대 홉 수(무한 루프 방지)

- IPv4: 32비트 주소 체계(약 43억 개). 점(`.`)으로 구분된 4옥텟의 10진수 표기(예: `203.0.113.5`). 주소 고갈로 사설 대역(예: `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)과 NAT를 널리 사용.
- IPv6: 128비트 주소 체계(매우 방대한 공간). 콜론(`:`)으로 구분된 16진수 표기(예: `2001:db8::1`). 자동 설정(SLAAC), 링크-로컬(`fe80::/10`), 보안(IPsec 내장) 등 현대 기능을 제공하며, 일반적으로 NAT 없이 엔드-투-엔드 통신을 지향.
- 전환/공존: 실제 환경에서는 듀얼 스택(IPv4+IPv6)로 공존 운용이 많으며, 동일 도메인에 `A`(IPv4)/`AAAA`(IPv6) 레코드가 함께 존재할 수 있음.

```bash
traceroute example.com
```

### 4. TCP vs UDP

- TCP: 연결 지향, 신뢰성 보장. 파일 전송, 웹(HTTP/HTTPS)
- UDP: 비연결, 빠르나 신뢰성 낮음. 스트리밍, 게임, VoIP
- 확인 도구:

```bash
netstat -tulnp   # 레거시
ss -tulnp        # 현대적 대체
```

### 5. 네트워크 도구와 계층 매핑

| 도구             | 관련 계층               | 역할                      |
| ---------------- | ----------------------- | ------------------------- |
| `ping`           | 네트워크(ICMP)          | 연결 확인, 지연 측정      |
| `traceroute`     | 네트워크(ICMP/TTL)      | 경로 추적, 병목 지점 찾기 |
| `netstat`/`ss`   | 전송(TCP/UDP), 네트워크 | 포트/연결 상태 확인       |
| `nslookup`/`dig` | 응용(DNS)               | 도메인 ↔ IP 매핑 확인     |
| `curl`/`wget`    | 응용(HTTP/FTP 등)       | 데이터 전송/다운로드      |
| `jq`             | 응용(데이터 처리)       | JSON 응답 파싱            |

### 6. 네트워크 문제 해결 순서 (실무 TIP)

1. 물리: 케이블/와이파이 연결 확인
2. IP 확인: `ifconfig` 또는 `ip addr`로 IP 할당 여부 확인
3. 연결 테스트: `ping`으로 통신 가능 여부 확인
4. 경로 추적: `traceroute`로 어느 홉에서 끊기는지 확인
5. DNS 확인: `nslookup`, `dig`으로 올바른 IP 변환 확인
6. 포트 상태: `netstat -tulnp` 또는 `ss -tulnp`로 서비스 포트 열림 확인
7. 서비스 점검: `curl`로 HTTP/HTTPS 요청 확인

```bash
# IP 확인
ip addr            # 또는 ifconfig

# 연결/경로
ping -c 4 example.com
traceroute example.com

# DNS
nslookup example.com
dig +short example.com

# 포트 상태
ss -tulnp | grep LISTEN

# 서비스 점검
curl -I https://example.com
```

### 7. mtr, tcpdump를 이용한 심층 진단

- `mtr`: `ping`+`traceroute` 결합. 지연/손실을 시간축으로 관찰 가능 → 간헐적 이슈 파악에 유용.
- `tcpdump`: 패킷 캡처로 DNS/TCP 핸드셰이크, ICMP 오류 등 실제 트래픽 확인.

```bash
# mtr 기본/심화
mtr -rwzc 100 example.com          # 100회 측정, 요약 보고서
mtr -6 -rwzc 100 example.com       # IPv6 강제
mtr --tcp -P 443 -rwzc 100 host    # TCP 443 기준 경로 품질

# DNS 트래픽 캡처(모든 인터페이스, 포트 53)
sudo tcpdump -ni any port 53 -vvv

# TCP 443 핸드셰이크만 관찰(SYN/ACK 위주)
sudo tcpdump -ni any 'tcp port 443 and (tcp[tcpflags] & (tcp-syn|tcp-ack) != 0)'

# ICMP 오류(Frag Needed 등 MTU 관련) 확인
sudo tcpdump -ni any icmp or icmp6
```

- 함께 쓰는 방법 예시:
  - `mtr`로 특정 홉 이후 손실 증가를 확인 → 같은 시간대 `tcpdump`로 ICMP 오류나 RST 빈발 여부를 상관 분석.
  - HTTP 느림: `mtr --tcp -P 443`로 경로 품질 확인 + `curl -v`와 `tcpdump`로 3-way/TLS 핸드셰이크 지연 구간 식별.
