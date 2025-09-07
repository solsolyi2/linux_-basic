### Linux Core 정리

1. Root 계정
   - Root account
     - 리눅스에서 가장 강력한 사용자 계정 (superuser account).
     - 시스템의 모든 명령, 파일, 자원에 제한 없는 접근 권한을 가짐.
   - 주 용도
     - 소프트웨어 설치/삭제
     - 시스템 설정 변경 (전역 설정)
   - 사용자 계정 관리
     - 하드웨어 및 네트워크 설정
   - 주의사항
     - 직접 root로 로그인하지 않고 sudo 사용 권장.
     - sudo → “superuser do”, 특정 명령만 관리자 권한으로 실행.
   - 참고 (FYI)
     - 루트 디렉토리(/) → 최상위 디렉토리
     - root 사용자의 홈 디렉토리 → /root

⸻

2. 대소문자 구분 & 공백 사용 금지
   - 리눅스는 **대소문자 구분**(case sensitive) 함.
   - File.txt ≠ file.txt (서로 다른 파일로 인식)
   - 명령어, 파일명, 프로그래밍 언어 모두 적용됨.
   - 공백 문제
   - 파일명이나 명령어에 공백이 있으면 다루기 매우 어려움.
   - 따라서 파일명에는 \_(언더바)나 -(하이픈)을 사용 권장.

⸻

3. Command Prompt (명령 프롬프트)
   - 운영체제(특히 리눅스/유닉스 계열)에서 명령어를 입력할 수 있는 텍스트 기반 인터페이스.
   - 사용자가 명령 입력 → 시스템이 처리 → 결과를 텍스트로 출력.
   - 특징
     - 리눅스의 핵심 사용 방식.
     - 윈도우의 “명령 프롬프트(cmd)“와 유사하지만 더 강력하고 다양함.

⸻

4. 파일 시스템 경로 (File system path)
   - 절대 경로 (Absolute Path)
     - /(root)부터 시작하는 전체 경로.
     - 예: /home/user/documents/report.txt
   - 상대 경로 (Relative Path)
     - 현재 위치를 기준으로 경로를 지정.
     - . → 현재 디렉토리
     - .. → 상위 디렉토리
   - 예시
     - 같은 디렉토리 파일: document.txt
     - 하위 디렉토리 접근: reports/report.txt
     - 상위 디렉토리 접근: ../fileInParentDir.txt

---

### 추가로 알아두면 좋은 점.

1.  sudo vs su 차이
    - sudo: 특정 명령만 관리자 권한으로 실행
    - su: root 계정으로 완전히 전환
2.  파일명 작성 습관
    - 영문 소문자 + - 또는 \_ 권장
    - 예: my_project_v1.txt
3.  경로 확인 명령어
    - pwd: 현재 작업 디렉토리 확인
    - ls: 현재 디렉토리 파일 목록 확인

---

- 실습

* 설치
  ```bash
  docker compose up
  ```
* docker Container ID 확인
  ```bash
  docker ps
  ```
* 접속(2개 모두 접속)

  ```bash
  docker exec -it {조회된 containerID} bin/bash
  ```

  ```bash
  ssh -p 2222 ubuntu@0.0.0.0
  ssh -p 2223 ubuntu@0.0.0.0
  ```

  ```bash
  ssh -p 2222 ubuntu@localhost
  ```

* 접속한 유저 확인

  ```bash
  whoami
  ```

* ipaddress

  ```bash
    hostname
  ```

* hostname 저장된 곳

  ```bash
    cat /ect/hostname
  ```

* 현재 디렉토리 위치

  ```bash
    pwd
  ```

* 현재 docker container 에서 사용할 수 있는 ipadress 확인

```bash
ifconfig
```

```bash
 ssh ubuntu@ipadress
```

- 현재 sudo를 이용하여 root 로 변경

```bash
sudo su
```

- 나가기
  ```bash
  exit
  ```
