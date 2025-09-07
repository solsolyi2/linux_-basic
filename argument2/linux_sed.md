### sed(Stream Editor) 정리

- 개요
  - sed는 텍스트 수정을 자동화할 수 있는 스트림 편집기(Stream Editor).
  - 파일이나 파이프 입력을 받아 텍스트 변환 작업을 수행.
  - 스크립트처럼 연속적인 명령을 적용 가능.

---

- 주요 기능

1. Line Addressing (라인 지정)

- 특정 줄이나 패턴과 일치하는 줄에만 작업 수행 가능.
- 예: 5번째 줄만 출력

```bash
sed 's/foo/bar/' file.txt
```

2. Substitution (치환)

- 가장 많이 쓰이는 기능 → 특정 문자열을 다른 문자열로 치환.
- 문법: s/pattern/replacement/flags
- 예: “foo”를 “bar”로 바꾸기

```bash
sed 's/foo/bar/g' file.txt
```

3. Deletion (삭제)

- 특정 패턴이 포함된 줄을 삭제.
- 예: “error”가 들어간 줄 삭제

```bash
sed '/error/d' file.txt
```

4. In-place Editing (직접 수정)

- \-i 옵션을 사용하면 원본 파일 자체를 수정.
- 예: 파일 안에서 직접 “http”를 “https”로 수정

```bash
sed -i 's/http/https/g' file.txt
```

5. 정리

- sed는 텍스트 파일을 빠르게 변환할 때 유용.
- 패턴 매칭 기반(line addressing, 치환, 삭제) 이 가능.
- \-i 옵션으로 원본 파일 직접 수정 가능.
