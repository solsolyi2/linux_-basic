파일 권한 및 소유권 관리 (Ownership & Permission)

### 1. 기본 개념

- 리눅스에서는 모든 파일과 디렉토리에 대해 소유자(owner) 와 그룹(group) 이 존재하며, 각각에 대해 권한이 설정됨.
- 권한은 소유자 → 그룹 → 기타 사용자 순으로 적용됨.

⸻

### 2. 소유자(Owner)와 그룹(Group)의 차이

- 소유자(owner)
  - 파일을 만든 사용자.
  - 해당 파일에 대해 가장 강력한 권한을 가짐.
  - 한 파일당 1명의 소유자만 존재.
- 그룹(group)
  - 여러 사용자를 묶어 관리하는 단위.
  - 같은 그룹에 속한 사용자들은 그룹 권한을 공유.
- 공동 작업 시 그룹 권한을 활용하면 편리.

- 예시 (ls -l 출력):

```bash
-rwxr-xr--  1 ubuntu devs  1024 Sep  5  12:00 script.sh
```

- 소유자: ubuntu → 권한 rwx
- 그룹: devs → 권한 r-x
- 기타 사용자: 권한 r--

### 3. 권한(permissions)의 종류

- 읽기(Read, r = 4) : 파일 내용 보기 / 디렉토리 목록 확인
- 쓰기(Write, w = 2) : 파일 수정 / 디렉토리에 파일 생성·삭제
- 실행(Execute, x = 1) : 실행 파일 실행 / 디렉토리 접근

- 권한은 3자리 숫자로 표현 가능:
  - rwxr-xr-- → 754 (소유자 7, 그룹 5, 기타 4)

4. 주요 명령어

- (1) chown (Change Ownership)

  - 파일/디렉토리의 소유자(owner) 또는 소유 그룹(group) 변경

  ```bash
  chown john file.txt                # 소유자를 john으로 변경
  chown john:developers file.txt     # 소유자 john, 그룹 developers로 변경
  chown -R john /home/john           # 디렉토리 전체 소유자를 john으로 변경
  ```

- (2) chmod (Change Mode)

  - 파일/디렉토리의 권한(permission) 변경

  ```bash
  chmod 755 file.txt      # 소유자 rwx, 그룹 rx, 기타 rx
  chmod g+w file.txt      # 그룹에 쓰기 권한 추가
  chmod -R a+rx /project  # 프로젝트 전체에 읽기/실행 권한 부여
  ```

  - 숫자 표기법: r=4, w=2, x=1 → 합산
  - 기호 표기법: u(user), g(group), o(others), a(all) + + - =

- (3) chgrp (Change Group)

  - 파일/디렉토리의 그룹 소유권 변경

  ```bash
  chgrp developers file.txt     # file.txt의 그룹을 developers로 변경
  chgrp -R developers /project  # /project 전체 그룹을 developers로 변경
  ```

### 5. 요약

- 소유자(owner): 파일 만든 사람, 1명만 존재
- 그룹(group): 여러 사용자 권한을 공유하는 단위
- 권한(permission): 읽기(r), 쓰기(w), 실행(x) → 숫자/기호로 표현
- 명령어:
- chown → 소유자 변경
- chmod → 권한 변경
- chgrp → 그룹 변경
- -R 옵션 → 하위 디렉토리까지 재귀적 적용

### 실무 팁

- 공동 작업 프로젝트 → 그룹 권한(chgrp, chmod g+rw) 적극 활용
- 중요한 파일은 소유자 이외에는 쓰기 권한(w)을 주지 않는 것이 안전
- chmod 777 은 모든 사용자에게 모든 권한을 주므로 위험
