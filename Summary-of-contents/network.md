## 네트워크 기본 개념 정리

### 1. OSI 7계층 (네트워크를 나누는 틀)
- 정의: 네트워크 통신 과정을 7단계로 나눈 모델. 도구가 어느 계층에서 동작하는지 알면 트러블슈팅이 쉬워집니다.
- 계층별 핵심:
  1) 물리(Physical): 케이블·무선 등 전기/무선 신호 전송. 예) LAN 케이블, Wi‑Fi 전파
  2) 데이터 링크(Data Link): 동일 네트워크 내 전송, MAC 주소 사용. 예) Ethernet, Wi‑Fi
  3) 네트워크(Network): 다른 네트워크 간 전달, 라우팅. IP, ICMP. `ping`, `traceroute`
  4) 전송(Transport): 애플리케이션 간 신뢰성 전송. TCP/UDP. `netstat`, `ss`
  5) 세션(Session): 연결(세션) 생성·유지·종료
  6) 표현(Presentation): 데이터 형식 변환·압축·암호화. 예) SSL/TLS
  7) 응용(Application): 사용자 서비스. HTTP, DNS, FTP, SMTP, SSH. `nslookup`, `dig`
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

### 3. IP 주소와 라우팅
- IP 주소: 네트워크에서 장치를 구분하는 주소
  - IPv4 예: `192.168.0.1`
  - IPv6 예: `2001:db8::1`
- 라우팅: 목적지까지 거칠 경로(라우터) 결정 → `traceroute`로 추적 가능
- TTL(Time To Live): 패킷이 지날 수 있는 최대 홉 수(무한 루프 방지)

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

| 도구 | 관련 계층 | 역할 |
| --- | --- | --- |
| `ping` | 네트워크(ICMP) | 연결 확인, 지연 측정 |
| `traceroute` | 네트워크(ICMP/TTL) | 경로 추적, 병목 지점 찾기 |
| `netstat`/`ss` | 전송(TCP/UDP), 네트워크 | 포트/연결 상태 확인 |
| `nslookup`/`dig` | 응용(DNS) | 도메인 ↔ IP 매핑 확인 |
| `curl`/`wget` | 응용(HTTP/FTP 등) | 데이터 전송/다운로드 |
| `jq` | 응용(데이터 처리) | JSON 응답 파싱 |

### 6. 네트워크 문제 해결 순서 (실무 TIP)
1) 물리: 케이블/와이파이 연결 확인
2) IP 확인: `ifconfig` 또는 `ip addr`로 IP 할당 여부 확인
3) 연결 테스트: `ping`으로 통신 가능 여부 확인
4) 경로 추적: `traceroute`로 어느 홉에서 끊기는지 확인
5) DNS 확인: `nslookup`, `dig`으로 올바른 IP 변환 확인
6) 포트 상태: `netstat -tulnp` 또는 `ss -tulnp`로 서비스 포트 열림 확인
7) 서비스 점검: `curl`로 HTTP/HTTPS 요청 확인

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
