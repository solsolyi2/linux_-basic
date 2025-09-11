netstat (네트워크 상태 확인 도구)

1. netstat 개요

netstat: 네트워크 연결 상태, 라우팅 테이블, 인터페이스 통계 등을 보여주는 다목적 네트워크 도구

활용:

네트워크 문제 진단

트래픽/연결 상태 모니터링

열려 있는 포트 및 서비스 확인

2. 주요 사용 사례 (Use Cases)

View Active Connections: 현재 활성화된 네트워크 연결 및 포트 확인

Display Routing Tables: 패킷이 어떤 경로로 전달되는지 확인

Monitor Interface Statistics: 패킷 수, 에러 등 네트워크 인터페이스 상태 점검

Identify Listening Ports: 현재 열려 있는 포트 확인 → 실행 중인 서비스 파악

3. 주요 옵션 (Common Options)

-a : 모든 연결 및 리스닝 포트 표시

-t : TCP 연결만 표시

-u : UDP 연결만 표시

-n : IP/포트 번호를 숫자로 출력 (DNS 변환 X)

-p : 연결된 프로세스 ID와 프로그램 이름 표시

-r : 라우팅 테이블 표시

-i : 네트워크 인터페이스 정보 표시

-s : 네트워크 통계 표시 (TCP/UDP/ICMP별)

4. 출력 정보 (Output)

Proto: 사용 프로토콜 (TCP, UDP 등)

Recv-Q / Send-Q: 수신/송신 큐에 대기 중인 데이터 크기

Local Address: 로컬 IP와 포트

Foreign Address: 원격 IP와 포트

State: 연결 상태

LISTEN: 연결 대기 중

ESTABLISHED: 연결 수립 및 데이터 전송 중

TIME_WAIT: 연결 종료 후 대기 중

CLOSE_WAIT: 연결 종료 절차 진행 중

PID/Program Name: 연결된 프로세스 ID 및 프로그램 이름

5. Listening Ports 확인

Local Address: 시스템이 리스닝 중인 로컬 IP/포트

Foreign Address: 보통 *:*로 표시 → 어디서든 접속 허용

State: 일반적으로 LISTEN 상태

예시:

netstat -tulnp

출력:

Proto Local Address Foreign Address State PID/Program name
tcp 0.0.0.0:22 0.0.0.0:_ LISTEN 15/sshd
tcp 127.0.0.1:35543 0.0.0.0:_ LISTEN -
udp 127.0.0.1:45972 0.0.0.0:\* LISTEN -

6. 사용 예시 (Examples)

# 라우팅 테이블 확인

netstat -r

# 활성 연결 및 관련 프로세스 확인

netstat -ap

# 인터페이스 및 패킷 통계 확인

netstat -i

# 열려 있는 포트 확인

netstat -an | grep LISTEN

✅ 정리 포인트

netstat은 네트워크 연결 상태를 한눈에 보여주는 필수 진단 도구

포트, 프로세스, 라우팅 테이블, 인터페이스 상태를 빠르게 확인 가능

실무에서는 ss, ip route, lsof -i 등 최신 대체 명령어와 함께 사용됨
