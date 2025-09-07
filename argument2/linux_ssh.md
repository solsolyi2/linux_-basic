리눅스 SSH & PAM 정리 문서

1. SSH 개요

- SSH (Secure Shell): 네트워크 상에서 안전하게 원격 시스템에 접속하기 위한 암호화 프로토콜.
- 주요 기능:
- 원격 서버 로그인
- 원격 명령 실행
- 파일 전송 (scp, sftp)
- 기본 포트: 22 (기본 포트 사용 시 -p 옵션 불필요)

---

2. SSH 사용 사례

- 서버 및 네트워크 관리자 → 원격 서버 관리
- 개발자 → 배포, 로그 확인, 문제 해결
- 일반 사용자 → 라즈베리파이, NAS 등 개인 장치 원격 접속

---

3. SSH 접속과 파일 전송

- 접속

```bash
ssh user@hostname # 기본 접속
ssh -p 2222 user@host # 포트 지정
ssh -i mykey.pem user@host # 키 파일 사용
exit # 종료
```

- 파일 전송
- scp: 단발성 복사

  ```bash
  scp local.txt user@host:/remote/dir/
  scp -r mydir user@host:/remote/dir/
  ```

- sftp: 대화형 전송

```bash
  sftp user@host
sftp> put local.txt
sftp> get remote.txt
sftp> exit
```

---

4.  SSH 키 인증

    - 키 쌍 생성

    ```bash
    ssh-keygen -t ed25519 -C "my-laptop"
    ```

    - 개인키: ~/.ssh/id_ed25519
    - 공개키: ~/.ssh/id_ed25519.pub
    - 서버 등록
      - 공개키를 서버 ~/.ssh/authorized_keys에 추가
    - 권한 설정

    ```bash
    chmod 700 ~/.ssh
    chmod 600 ~/.ssh/authorized_keys
    chmod 600 ~/.ssh/id_ed25519
    ```

- 퍼블릭키/프라이빗키 개념

  - 프라이빗키(Private Key)
    - 내 컴퓨터(클라이언트)에만 보관해야 함
    - 절대 유출되면 안 됨
  - 퍼블릭키(Public Key)
    - 서버에 등록
    - 프라이빗키와 짝을 이뤄 인증
  - 동작 원리
    - 서버는 퍼블릭키로 암호화한 메시지를 보냄
    - 클라이언트는 프라이빗키로만 복호화 가능 → 신원 확인 완료
    - 장점: 비밀번호 없이 안전하고 자동화에도 적합

- PAM (Pluggable Authentication Modules):

  - 리눅스에서 인증·계정·세션 정책을 모듈화하여 ssh, sudo, login 등에서 공통으로 사용
  - 동작 단계
    - auth : 비밀번호·OTP 확인
    - account : 계정 만료, 로그인 제한 확인
    - password : 비밀번호 변경 규칙
    - session : 환경 변수, 로그 기록, 자원 제한
