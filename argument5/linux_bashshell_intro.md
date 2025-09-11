## Bash Shell 기초

### 1. Bash Shell 개요

- Bash (Bourne Again Shell)

- 리눅스/유닉스에서 가장 널리 쓰이는 명령어 해석기(Command-line interpreter)

- 대부분의 리눅스 배포판과 macOS(Catalina 이전)의 기본 셸

- 개발 배경

  - GNU 프로젝트의 Brian Fox가 개발

  - 기존 Bourne Shell(sh)의 개선 버전

  - GPL 라이선스로 공개

### 2. Bash Shell Script

- Bash 스크립트는 명령어를 파일에 저장해 자동 실행할 수 있는 방법

- 작성 예시

```bash
# my_script.sh 생성
vi my_script.sh

#!/bin/bash

# 주석(Comment)
echo "Hello, World!"   # 터미널에 출력

# 실행 권한 부여
chmod +x my_script.sh

# 스크립트 실행
./my_script.sh
```

### 3. Sourcing a Script

- source 명령어나 .(dot) 사용 → 새 프로세스가 아닌 현재 셸 환경에서 실행

- 차이점: 스크립트 안에서 정의한 변수, 함수, 설정값이 현재 셸에 유지됨

- 예시

```bash
source my_script.sh
# 또는
. my_script.sh

# → 환경 변수, alias, 함수 등을 현재 세션에 적용
```

### 4. 활용 포인트

- 스크립트 실행 (./)

  - 독립 프로세스로 실행

  - 스크립트 내 변수/함수는 현재 셸에 반영되지 않음

- 스크립트 소싱 (source)

  - 현재 셸 환경에 바로 반영

  - 환경 초기화, 변수/alias 설정에 유용

### 정리 포인트

- Bash는 리눅스 기본 셸, 자동화와 스크립팅에 핵심
- 스크립트 실행 전에는 반드시 chmod +x로 **실행 권한** 을 줘야 함
- ./script.sh와 source script.sh는 실행 방식과 환경 반영 범위가 다르므로 상황에 맞게 선택
