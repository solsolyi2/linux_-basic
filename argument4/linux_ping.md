## ping (네트워크 연결 확인 도구)

### 1. ping 개요

- ping: 네트워크 유틸리티, 원격 장치가 도달 가능한지 확인하고 왕복 시간(RTT, Round-Trip Time)을 측정

- 활용:

  - 네트워크 연결 문제 진단

  - 지연 시간(latency) 측정

  - 원격 호스트가 응답 가능한지 확인

### 2. 동작 원리

- ICMP Echo Request → Echo Reply 방식 사용

- 대상(IP/호스트)에게 ICMP 요청 패킷을 전송 → 응답이 오면 도달 가능

- RTT 측정: 요청→응답 소요 시간으로 네트워크 성능 평가

- OSI 7계층에서 네트워크 계층(L3) 에 해당

### 3. OSI 7계층 복습

- Physical (L1): 물리적 전송 (케이블, 스위치)

- Data Link (L2): 네트워크 연결 관리, 오류 처리 (Ethernet, Wi-Fi)

- Network (L3): IP 주소 지정, 라우팅 (ping, ICMP 동작 계층)

- Transport (L4): 종단 간 데이터 전송 (TCP, UDP)

- Session (L5): 세션 관리

- Presentation (L6): 데이터 표현/암호화/압축

- Application (L7): 사용자 애플리케이션 계층 (HTTP, FTP, DNS 등)

### 4. 주요 사용 사례

- 네트워크 연결 확인: 원격 호스트 접근 가능 여부 체크

- 네트워크 지연 측정: RTT(왕복 시간) 확인

- 패킷 손실 탐지: 응답하지 않은 요청 수 확인

- 네트워크 문제 진단: 응답 없음, 높은 지연 → 장애 원인 추적

### 5. 주요 옵션

- \-c <count> : 지정한 횟수만큼 ping 수행

```bash
ping -c 5 google.com
```

- \-i <interval> : ping 간격 설정 (기본 1초)

- \-W <timeout> : 응답 대기 시간 설정(초)

- \-s <size> : 패킷 크기 설정 (기본 56바이트)

- \-t <TTL> : 패킷의 TTL(Time To Live) 설정

### 6. 출력 정보

- Reply from IP: 응답 IP 주소 표시

- Bytes: 전송된 데이터 크기 (기본 56바이트 + ICMP 헤더 8바이트)

- Time: RTT(밀리초) → 네트워크 지연 시간

- TTL: 패킷이 살아남을 수 있는 홉 수(네트워크 경로 길이 간접 확인)

- 예시:

```bash
ping google.com
64 bytes from 74.125.138.139: icmp_seq=1 ttl=37 time=75.6 ms
64 bytes from 74.125.138.139: icmp_seq=2 ttl=37 time=67.8 ms
```

### 정리

- ping은 네트워크 기본 진단 도구

- ICMP 기반으로 동작 → 연결 가능 여부, 지연, 패킷 손실 확인

- 실무에서는 ping 결과만으로는 충분하지 않고, traceroute, netstat, dig 등과 함께 사용
