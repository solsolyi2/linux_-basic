Linux 기초 명령어 정리

### 1. 파일 시스템 탐색 (Navigating File System)

- cd (Change Directory)
  - 디렉토리 이동.
  - 인자가 없으면 홈 디렉토리로 이동.
- pwd (Print Working Directory)
  - 현재 작업 중인 디렉토리의 절대 경로 출력.
- ls (List)
  - 디렉토리 내용 출력.
- 옵션:
  - -l: 자세히 출력
  - -a: 숨김 파일 포함

⸻

### 2. 파일 관리 (File Management)

- touch
  - 새 파일 생성.
  - 기존 파일이 있으면 수정 시간을 업데이트.
- cp (Copy)
  - 파일/디렉토리 복사.
  - 디렉토리 전체 복사.
  ```bash
   cp -r sourcedir destdir
  ```
- vi (or vim)
  - 텍스트 편집기 실행.
  - 파일을 열고 수정할 수 있음.
- mkdir (Make Directory)
  - 새 디렉토리 생성.
- -p: 여러 단계 디렉토리 한 번에 생성.
- rm (Remove)
  - 파일/디렉토리 삭제.
  - -r: 디렉토리 및 내부 내용 삭제.
  - -rf: 강제 삭제(주의 필요).

⸻

### 3. 검색과 찾기 (Searching and Locating)

- find
  - 파일/디렉토리를 조건(이름, 타입, 수정시간 등)으로 검색.
- 예시:

  - 홈 디렉토리 내 .txt 파일 찾기

  ```bash
   find /home -name "\*.txt"
  ```

  - 최근 7일간 수정된 로그 파일 찾기

  ```bash
  find /var/log -type f -mtime -7
  ```

- locate
  - 데이터베이스 기반 빠른 파일 검색.
- updatedb 명령으로 주기적으로 DB 업데이트 필요.
- 예시:

  - 모든 png 파일 경로 출력

  ```bash
  locate "\*.png"
  ```

  - 대소문자 무시하고 “project” 포함된 경로 검색

  ```bash
  locate -i "project"
  ```

⸻

### 4. 도움말 (Help)

- whatis
  - 명령어의 한 줄 설명.
  - 데이터베이스 기반 (업데이트 필요).
- --help
  - 대부분의 명령어 뒤에 붙여 간단한 옵션 설명 확인.
  - 예:
  ```bash
  ls --help
  ```
- man
  - 매뉴얼 페이지 출력 (자세한 설명, 옵션, 예시).
  - 예:
  ```bash
   man ls
  ```

⸻

### 추가 팁

- rm -rf는 매우 위험하므로 주의! (/에 실행하면 시스템 전체 삭제됨)
- find는 실시간 검색, locate는 DB 검색 → 속도 차이가 있음. \* 초보자는 man 페이지를 습관적으로 참고하는 것이 좋음.

### 실습

- root로 컨테이너 접속 완료

```bash
docker exec -it {조회된 containerID} bin/bash
```

- 이동

```bash
cd /tmp
```

- 생성

```bash
touch hello
```

- 복사

```bash
cp {복사할 파일 명 } {생성할 파일명}
```

- 파일 편집

```bash
 vi 편집할 파일 명
```

- 편집 명령어
- i (insert)
- ESC => : => wq! 종료

- 디렉토리 만들기

```bash
mkdir new
```

- 디렉토리 삭제

```bash
rm -r new
```

- 이름에 he가 들어가는 모든 파일 찾기(find)

```bash
find . -name he*
```

- locate(DB기준)
  - etc에 updatedb.conf 있는 PRUNEPATHS를 제외한 곳을 데이터 저장
  - db 업데이트
  ```bash
  sudo updatedb
  ```
  - 파일 찾기
  ```bash
  locate -i hello
  ```
