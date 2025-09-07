## 환경 변수 (Environment Variables)

1. 개념
   - Key-Value 쌍으로, 프로세스가 실행되는 환경을 정의.
   - 애플리케이션 및 시스템 프로세스에 설정 정보와 실행 맥락을 제공.
   - 시스템 동작, 사용자 설정, 프로그램 실행 경로 등을 제어할 수 있음.

---

2. 활용 사례 (Use cases)
   - System Configuration
     - 시스템 기본 경로, 로케일, 시스템 설정 지정
   - Application Configuration:
     - DB 연결 정보, 파일 경로, 애플리케이션 설정값 지정
   - User Context:
     - 쉘 종류, 홈 디렉토리, 기본 에디터 등 사용자 환경 설정

---

3. 자주 쓰이는 환경 변수
   - PATH : 실행 파일 검색 경로
   - HOME : 현재 사용자 홈 디렉토리
   - USER : 로그인한 사용자 이름
   - SHELL : 기본 쉘 (예: /bin/bash)
   - PWD : 현재 작업 디렉토리
   - TERM : 터미널 타입
   - LD_LIBRARY_PATH : 공유 라이브러리 검색 경로
   - PYTHONPATH : 파이썬 모듈 검색 경로
   - JAVA_HOME : 자바 JDK/JRE 설치 위치

---

4. 환경 변수 확인 명령어

   - env : 현재 환경 변수 목록 출력
   - printenv VAR : 특정 변수 값 출력
   - set : 모든 변수(쉘 변수 + 환경 변수) 출력

5. 환경 변수 설정

- 임시 설정 (현재 세션만)

```bash
MY_VAR="Hello"
echo $MY_VAR
```

- 하위 프로세스까지 적용 (export 필요)

```bash
export MY_VAR="Hello World"
```

- 스크립트에서 활용

```bash
echo $HOME

if [ "$USER" == "root" ]; then
  echo "You are root"
else
  echo "You are not root"
fi
```

6. 환경 변수 영구 저장
   - 모든 사용자 적용: /etc/environment, /etc/profile
   - 특정 사용자만 적용: ~/.bashrc, ~/.bash_profile, ~/.profile

- 차이
  - .bashrc → 새 터미널(인터랙티브 쉘) 열 때마다 실행
  - .bash_profile → 로그인 시 1회 실행

# 정리

    * 환경 변수는 시스템 동작과 애플리케이션 설정을 제어하는 핵심 요소
    * 확인: env, printenv, set
    * 임시 적용: export VAR=value
    * 영구 적용: ~/.bashrc, /etc/environment 에 추가
    * 자주 쓰이는 변수: PATH, HOME, USER, JAVA_HOME, PYTHONPATH 등

### 실습

- 현재 세션민 가능

```bash
 MY_VAR="HELLO WORLD"
```

```bash
$MY_VAR

HELLO WORLD
```

- 하위 세션까지 가능

```bash
export MY_VAR="HELLO WORLD"
```

```bash
$MY_VAR

HELLO WORLD
```

### 환경 변수 개념 요약 정리

1. 현재 세션만 적용(터미널을 닫거나 새 터미널을 열면 사라진다.)

```bash
MY_VAR="HELLO WORLD"
echo $MY_VAR
# 출력: HELLO WORLD
```

2. 하위 세션까지 적용 (export)

- export 를 붙이면, 현재 터미널에서 새로 실행되는 하위 프로세스(자식 프로세스) 에도 전달

```bash
export MY_VAR="HELLO WORLD"
echo $MY_VAR
# 출력: HELLO WORLD
```

```bash
export MY_VAR="HELLO"
bash   # 새로운 하위 쉘 실행
echo $MY_VAR   # HELLO 가 출력됨
```

- 위의 문제점은 터미널 닫으면 사라진다 -> **영구 저장**을 하려면 쉘 초기화 스크립트에 변수 설정을 추가필요

- 모든 사용자 적용
  - /etc/environment, /etc/profile
    → 시스템 전체 사용자에게 동일하게 적용
- 특정 사용자만 적용
  - ~/.bashrc : 새로운 터미널 열릴 때마다 실행
  - ~/.bash_profile : 로그인 시 1회 실행
- 보통 개인 개발 환경 변수는 ~/.bashrc에 추가
  ```bash
  echo 'export JAVA_HOME=/usr/lib/jvm/java-17' >> ~/.bashrc
  source ~/.bashrc
  ```

---

### bashrc vs .bash_profile 차이

리눅스에서 터미널(쉘)이 실행될 때, 초기화 스크립트 파일들을 읽어서 환경 변수를 설정.
여기서 어떤 파일이 실행되는지는 상황에 따라 다름.

---

1. .bashrc
   - 위치: 각 사용자 홈 디렉토리 (~/.bashrc)
   - 언제 실행?
   - 새 터미널 창을 열 때마다 실행.
   - 즉, “대화형(interactive) 쉘”이 시작될 때마다 적용.

- 예시:
  - 이미 로그인한 상태에서 새 터미널 탭 열면 → .bashrc 실행
  - bash 라고 입력해서 새 bash 쉘 열면 → .bashrc 실행

---

2. .bash_profile
   - 위치: 각 사용자 홈 디렉토리 (~/.bash_profile)
   - 언제 실행?
   - 로그인할 때 딱 1번 실행.
   - 즉, “로그인 쉘(login shell)” 시작 시 적용.

- 예시:
- 서버에 SSH 접속했을 때 → .bash_profile 실행
- 로컬 PC에서 계정 로그인할 때 (처음 로그인 시) → .bash_profile 실행

---
