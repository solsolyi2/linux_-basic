## 리눅스 Inode & 링크 정리

### 1. Inode란?

- 리눅스 파일 시스템에서 파일 메타데이터(정보)를 저장하는 구조체
- 파일의 실제 데이터 블록 위치와 속성 정보(소유자, 권한, 크기, 시간 등)를 가짐
- 파일 이름은 디렉토리에 저장되고, 실제 데이터는 Inode가 관리

즉, 이름은 주소록(디렉토리), 본문은 Inode

### 2. Inode에 저장되는 정보

- 파일 종류 (일반, 디렉토리, 링크 등)
- 소유자 (UID), 그룹 (GID)
- 권한 (rwx)
- 파일 크기
- 생성/수정/접근 시간 (ctime, mtime, atime)
- 데이터 블록 위치(실제 내용 저장된 위치)
- 링크 수 (hard link 수)

### 3. 링크(Link)의 종류

#### 1. 하드 링크 (Hard Link)

- 같은 Inode 번호를 공유
- 원본 파일과 링크는 동일한 데이터를 가리킴
- 원본 삭제해도 다른 하드 링크가 남아있으면 데이터 유지

```bash
ln file.txt hardlink.txt
ls -li
```

- 출력 예시(inode 번호가 같음)

```bash
12345 -rw-r--r-- 2 user group ... file.txt
12345 -rw-r--r-- 2 user group ... hardlink.txt
```

#### 2. 심볼릭 링크 (Symbolic Link)

- 별도의 Inode 생성 → 원본 파일 경로를 가리킴
- Windows의 "바로가기"와 유사
- 원본 삭제 시 링크는 깨짐 (dangling link)

```bash
ln -s file.txt symlink.txt
ls -li
```

- 출력 예시(inode 번호가 다름)

```bash
12345 -rw-r--r-- 1 user group ... file.txt
12346 lrwxrwxrwx 1 user group ... symlink.txt -> file.txt
```

### 4. 차이점 요약

| 구분            | 하드 링크                      | 심볼릭 링크        |
| --------------- | ------------------------------ | ------------------ |
| Inode 번호      | 원본과 동일                    | 다른 번호 할당     |
| 데이터 저장     | 원본과 동일 데이터 블록 가리킴 | 원본 경로만 가리킴 |
| 원본 삭제 시    | 데이터 유지                    | 링크 깨짐          |
| 다른 파일시스템 | 불가                           | 가능               |
| 디렉토리 링크   | 제한적 사용                    | 가능               |

### 5. 실습 예시

#### 1. 하드 링크 만들기

- 같은 inode, 링크 수 증가

```bash
echo "hello" > a.txt
ln a.txt b.txt
ls -li
```

#### 2. 심볼릭 링크 만들기

- inode 다름, c.txt -> a.txt 형태로 표시

```bash
ln -s a.txt c.txt
ls -li
```

### 6.추가 정리

- 링크 수 확인: ls -l 두 번째 열 숫자 = 하드 링크 개수

- inode 번호 확인: ls -i

- find 명령어로 inode 찾기:

```bash
find . -inum 12345
```
