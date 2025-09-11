## traceroute (네트워크 경로 추적 도구)

### 1. traceroute 개요

- traceroute: 네트워크 진단 도구

- 목적지까지 패킷이 지나가는 라우터(홉, hop) 경로를 추적

- 활용:

  - 병목 지점 식별

  - 지연 시간 측정

  - 패킷 손실 위치 확인

### 2. 동작 원리

- Hop: 출발지→목적지까지 여러 라우터(게이트웨이)를 거치며 이동

- TTL(Time To Live): 패킷 수명. 각 홉마다 TTL이 1씩 감소

- TTL=0이 되면 라우터가 ICMP Time Exceeded 메시지를 반환 → 해당 홉 식별 가능

- Incremental TTL: traceroute는 TTL을 1부터 시작해 2, 3… 점차 늘리며 각 홉을 추적

- Multiple Packets: 보통 홉마다 3개의 패킷을 전송 → RTT(왕복시간) 평균 확인

### 3. 주요 옵션

- \-n : 호스트 이름 대신 IP만 표시

- \-m <hops> : 추적할 최대 홉 수 지정

- \-q <queries> : 홉당 probe 패킷 개수 설정 (기본 3개)

- \-w <timeout> : 응답 대기 시간(초) 설정

- \-f <first_ttl> : 초기 TTL 값 설정 (중간부터 추적할 때)

- \-I : UDP 대신 ICMP 사용

- \-T : TCP 사용

### 4. 출력 정보

- Hop Number: 각 홉 번호

- IP/Hostname: 해당 홉의 IP 주소 및 호스트 이름

- Round-trip Time (RTT): 패킷이 홉까지 왕복하는 데 걸린 시간 (보통 3회 측정)

- Asterisk (\*): 응답 없음 → 패킷 손실 또는 필터링 의심

### 5. 트러블슈팅 활용

- Slow Response: RTT가 높은 홉 → 지연 원인 확인

- Packet Loss: 특정 홉에서 \* 표시 반복 → 손실 발생

- Unexpected Routes: 경로가 우회/루프 발생 시 라우팅 문제 가능

### 정리

- ping이 단순히 "연결 여부와 RTT"만 알려준다면, traceroute는 **경로상 어떤 지점에서 문제가 생기는지** 를 구체적으로 보여줌.
- 네트워크 장애 분석 시 ping + traceroute 조합이 효과적.
