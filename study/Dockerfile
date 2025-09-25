# 베이스 이미지: Ubuntu 24.10을 기반으로 컨테이너를 구성
FROM ubuntu:24.10

# 필수 패키지 설치:
# - apt-get update: 패키지 인덱스를 최신 상태로 갱신
# - openssh-server: SSH 접속을 위한 서버
# - sudo: 일반 사용자에게 관리자 권한 부여 시 필요
# - net-tools: ifconfig 등 네트워크 유틸리티 제공

RUN apt-get update && apt-get install -y \
  openssh-server sudo systemd systemd-sysv \
  net-tools iproute2 \
  tcpdump ethtool plocate man-db vim traceroute fdisk \
  dnsutils iputils-ping cron jq
# 사용자 생성/비밀번호 설정:
# - useradd 옵션 설명
#   - -rm: 홈 디렉터리 생성
#   - -d /home/ubuntu: 홈 디렉터리 경로
#   - -s /bin/bash: 로그인 셸 지정
#   - -g root -G sudo: 기본 그룹 root, 보조 그룹 sudo 지정
#   - -u 1001: UID를 1001로 고정
# 사용자 생성은 재실행 시에도 실패하지 않도록 안전하게 처리
# 다음과 같은 경우 `useradd`가 "user 'ubuntu' already exists"(exit 9)로 실패할 수 있음
#  - 이전 빌드/외부 캐시/멀티스테이지 결과로 이미 ubuntu 계정이 만들어진 이미지 위에서 다시 실행될 때
#  - 기반 이미지(또는 커스텀 베이스)가 이미 'ubuntu' 사용자를 포함하는 변종일 때
#  - 앞선 단계(스크립트/패키지 설치 훅 등)에서 동일 사용자가 생성된 경우
# 따라서 이미 존재하면 스킵하고 필요한 속성만 보강
RUN if id -u ubuntu >/dev/null 2>&1; then \
      usermod -a -G sudo -s /bin/bash -g root ubuntu; \
    else \
      useradd -rm -d /home/ubuntu -s /bin/bash -g root -G sudo -u 1001 ubuntu; \
    fi
 # 초기 비밀번호 설정(운영환경에서는 반드시 변경 필요)
RUN echo 'ubuntu:password' | chpasswd 

# SSH 데몬 준비 및 설정:
# - /var/run/sshd 디렉터리 생성: sshd 실행에 필요한 런타임 디렉터리
# - PermitRootLogin yes: root 계정의 SSH 로그인을 허용
RUN mkdir -p /var/run/sshd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# PAM 설정 조정:
# - UsePAM no: PAM 사용 비활성화로 로그인 직후 세션 종료 문제 방지(환경에 따라 필요)
RUN sed -i 's/UsePAM yes/UsePAM no/' /etc/ssh/sshd_config

# 포트 공개 선언: SSH 기본 포트 22
# 실제 포트 매핑은 `docker run -p <호스트포트>:22`로 지정.
EXPOSE 22

# 컨테이너 시작 시 sshd 포그라운드 실행(-D): 컨테이너가 바로 종료되지 않도록 유지
CMD [ "/usr/sbin/sshd","-D" ]
