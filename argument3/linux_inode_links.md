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
