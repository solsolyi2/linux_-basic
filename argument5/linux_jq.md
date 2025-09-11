## jq (JSON 처리 도구)

### 1. jq 개요

- jq: 리눅스/유닉스에서 JSON 데이터를 파싱, 조작, 변환하는 경량 CLI 도구

- JSON 문서에서 쿼리, 필터, 변환, 추출을 간단한 문법으로 수행 가능

- 로그 분석, API 응답 처리, 자동화 스크립트에 자주 활용됨

### 2. 주요 기능 (Key Features)

- JSON Parsing & Manipulation: JSON 구조 탐색, 특정 필드 선택, 데이터 변환

- Filtering & Searching: 조건에 따른 데이터 필터링/검색

- Formatting & Pretty-Printing: 가독성 좋은 포맷팅 or 최소화된 압축 출력

- Transforming JSON: 필드 수정, 키 이름 변경, 데이터 구조 재배치

- Composability: 연산자 체이닝으로 복잡한 조작도 간결하게 수행

### 3. 기본 문법과 옵션

```bash
jq <filter> [file]
```

#### Common Filters

- `.` : 전체 JSON 문서

- `.key` : 특정 키 선택

- `[]` : 배열의 모든 요소 선택

- `|` : 연산자 체이닝

### Common Options

- `-r` : JSON 포맷이 아닌 raw text 출력

- `-s` : 입력 전체를 단일 JSON 배열로 읽음

- `-c` : compact 출력 (공백 최소화)

- `-M` : 색상 출력 비활성화

### 4. 필터 활용 예시

```bash
# 특정 필드 추출
echo '{"name":"John","age":30}' | jq '.name'
# "John"

# 배열에서 특정 값 추출
echo '[{"name":"John","age":30},{"name":"Jane","age":25}]' | jq '.[].name'
# "John"
# "Jane"

# JSON 데이터 수정
echo '{"name":"John","age":30}' | jq '.age = 31'
# {
#   "name": "John",
#   "age": 31
# }

# 구조 변경
echo '[{"name":"John","age":30},{"name":"Jane","age":25}]' | jq '{names:.[].name}'
# { "names": "John" }
# { "names": "Jane" }


```

5. 옵션 활용 예시

```bash
# -r : raw 출력
echo '{"name":"Alice","age":25}' | jq -r '.name'
# Alice

# -s : 여러 파일을 배열로 읽기
jq -s '.' file1.json file2.json
# [
#   { "name": "Alice" },
#   { "name": "Bob" }
# ]

# -c : compact 출력
echo '{"name":"Alice","age":25}' | jq -c '.'
# {"name":"Alice","age":25}

# -M : 색상 제거
echo '{"name":"Alice","age":25}' | jq -M '.'

```

### 정리

- jq는 JSON 처리의 만능 칼: API 응답, 로그 분석, 자동화에서 필수

- 단순 출력부터 데이터 변환·재구성까지 지원

- 옵션(-r, -s, -c)과 필터(., .key, [], |)만 알아도 대부분 활용 가능
