## 리눅스 패키지 관리: apt

### 1. apt란?

- Advanced Package Tool

- Debian 계열(Ubuntu 등) 리눅스에서 소프트웨어 패키지를 관리하는 도구

- 패키지 설치, 업데이트, 삭제, 검색 등을 손쉽게 수행

### 2. 기본 명령어

#### 1. 패키지 목록 갱신

```bash
sudo apt update
```

- 최신 패키지 목록을 서버에서 가져옴
- 설치 전 반드시 실행 권장

#### 2. 패키지 설치

```bash
sudo apt install package_name
```

- 예

```bash
sudo apt install vim
```

#### 3. 패키지 삭제

```bash
sudo apt remove package_name
```

- 설정 파일은 남기고 프로그램만 삭제

- 완전히 제거하려면:

```bash
sudo apt purge package_name
```

#### 4. 시스템 업그레이드

```bash
sudo apt upgrade
```

- 설치된 모든 패키지를 최신 버전으로 업그레이드

### 3. 유용한 명령어

명령어 설명

```bash
# 패키지 검색
apt search package
#패키지 상세 정보 확인
apt show package
# 설치된 패키지 목록
apt list --installed
# 더 이상 필요 없는 패키지 자동 제거
apt autoremove
```

### 4. 실습 예시

#### 1. 설치 가능한 패키지 검색

```bash
apt search nginx
```

#### 2. nginx 설치 및 상태 확인

```bash
sudo apt install nginx
systemctl status nginx
```

#### 3. 불필요한 패키지 정리

```bash
sudo apt autoremove
```

### 5. 주의할 점

- update는 패키지 목록만 갱신, 실제 설치/업데이트는 upgrade 필요

- remove와 purge의 차이:

  - remove: 실행 파일만 제거
  - purge: 설정 파일까지 제거

- root 권한 필요 (sudo 붙여 실행)

#### 6. 추가 정리

- Debian/Ubuntu = apt, apt-get 둘 다 가능 (최근엔 apt 권장)

- RHEL/CentOS 계열은 yum/dnf 사용 → 계열별 차이 설명 가능
