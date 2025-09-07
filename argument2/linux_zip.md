## tar, gzip, gunzip 정리

1. tar (Tape Archive)

- 역할: 여러 파일을 하나의 파일로 묶어 아카이브(archive) 생성. (일명 tarball)
- 주의: 기본적으로 압축 기능은 없음, 주로 gzip이나 bzip2와 함께 사용.
- 자주 쓰는 옵션
  - \-c : 새 아카이브 생성
  - \-x : 아카이브에서 파일 추출
  - \-v : 처리 과정 출력 (verbose)
  - \-f : 아카이브 파일 이름 지정
  - \-z : gzip으로 압축
  - \-j : bzip2로 압축
  ```bash
  tar -cvf archive.tar file1 file2   # 파일 묶기
  tar -xvf archive.tar              # 파일 풀기
  tar -czvf archive.tar.gz file1 file2  # gzip으로 압축하며 묶기
  ```

2. gzip (GNU Zip)

- 역할: 파일을 gzip 알고리즘으로 압축.
- 특징: 원본 파일을 .gz 확장자로 교체.

- 자주 쓰는 옵션

  - \-d : 압축 해제
  - \-v : 압축 과정 자세히 출력

  ```bash
  gzip file.txt      # file.txt → file.txt.gz 로 압축
  gzip -d file.txt.gz  # 압축 해제
  ```

3. gunzip (GNU Unzip)

- 역할: gzip으로 압축된 파일을 해제.
- .gz 파일을 원래 파일로 복원.

```bash
gunzip file.txt.gz   # file.txt 로 복원
```

4. 요약

- 여러 파일을 묶을 때는 tar,
- 압축할 때는 gzip,
- 풀 때는 gunzip을 사용.
