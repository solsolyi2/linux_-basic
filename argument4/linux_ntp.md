## NTP(Network Time Protocol)

### 1. 개요

- NTP: 네트워크 상의 여러 컴퓨터의 시계를 동기화하기 위한 프로토콜

- 원자시계, GPS 등 고정밀 시간원을 기반으로 한 시간 서버와 동기화

- 목적: 시스템 간 시간 차이를 줄이고, 네트워크/로그/보안 이벤트의 일관성을 유지

### 2. NTP 주요 기능

- Time Synchronization: 네트워크 전반에 걸쳐 정확한 시간 동기화 제공

- High Precision: 밀리초~마이크로초 단위의 고정밀도 시간 동기화 가능

- Redundancy: 다수의 NTP 서버와 연결해 장애 시 자동 대체 가능

- Time Drift Compensation: 시스템 시계의 오차를 조금씩 보정하여 갑작스러운 시간 변경 방지

### 3. NTP 명령어 & 설정

```bash
# 빠르게 동기화

ntpd -qg
```

```bash
# 설정 파일 확인

vi /etc/ntp.conf
→ 동기화할 NTP 서버 목록 등을 설정
```

### 3. chronyd (NTP 대안)

#### 1. 개요

- chronyd: ntpd의 경량 대체제

- 전통적인 NTP가 성능이 낮을 수 있는 환경(가상화, 불안정한 네트워크)에서 효과적

- 빠른 수렴, 네트워크 변동에 강한 회복력, 가상화 환경에서의 향상된 성능 제공

#### 2. 주요 특징

- Fast Convergence: 빠르게 정확한 시간으로 수렴

- Resilience: 네트워크 지연, 변동성에도 안정적인 동작

- Temperature Compensation: 하드웨어 클럭 오차 보정 기능

- Virtualized Environments 지원: 가상 머신 환경에서 더 나은 성능

### 정리

- NTP: 전통적이고 보편적으로 쓰이는 시간 동기화 프로토콜

- chronyd: 더 빠르고, 가상화/불안정 네트워크에 최적화된 최신 대안
