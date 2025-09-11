## cURL & wget

### 1. 개요

- cURL: 서버와 데이터를 주고받는 범용 도구. API 테스트, 데이터 전송, 업로드/다운로드 가능.

- wget: 파일 다운로드에 특화된 도구. 이어받기, 재귀 다운로드 지원.

### 2. 기본 사용법

- cURL

```bash
curl [옵션] [URL]
```

```bash
 curl https://example.com
```

- wget

```bash
wget [옵션] [URL]
```

```bash
예) wget https://example.com/file.zip
```

### 3. 주요 옵션 비교

#### 1. 출력/저장

- cURL

  - \-o 파일명 : 파일로 저장

  - \-O : 원격 파일명 그대로 저장

- wget

  - \-O 파일명 : 파일명 지정

  - \-P 경로 : 저장 경로 지정

#### 2 요청/전송

- cURL

  - \-X GET/POST/PUT/DELETE : 요청 방식 지정

  - \-d "key=value" : POST 데이터 전송

  - \-H "헤더: 값" : 요청 헤더 추가

- wget

  - 주로 다운로드에 집중 (폼 전송/헤더 지정도 가능하지만 제한적)

#### 3. 인증

- cURL

  - \-u "id:pw" : Basic Auth

  - \-H "Authorization: Bearer TOKEN" : 토큰 인증

- wget

  - \--user=ID --password=PW

  - \--header="Authorization: Bearer TOKEN"

#### 4. 리다이렉트/추적

- cURL

  - \-L : 리다이렉트 따라가기

  - \-i : 응답 헤더 출력

  - \-v : 상세 로그

- wget

  - 기본적으로 리다이렉트 지원

  - \--max-redirect=N : 리다이렉트 제한

#### 5. 다운로드/업로드

- cURL

  - 업로드: -F "file=@경로"

  - 다운로드: -O (단건)

- wget

  - 이어받기: -c

  - 재귀 다운로드: -r -np -l N

  - 속도 제한: --limit-rate=200k

  - 백그라운드: -b

### 4. 사용 예시

- cURL

  - 웹페이지 HTML 확인

  ```bash
  curl https://naver.com
  ```

  - JSON API 호출

  ```bash
  curl -H "Content-Type: application/json" \
     -d '{"id":"sol","pw":"1234"}' \
     https://api.example.com/login
  ```

  - 파일 업로드

  ```bash
  curl -F "file=@data.csv" https://example.com/upload
  ```

- wget

  - 파일 다운로드

  ```bash
   wget https://example.com/file.zip
  ```

  - 중단된 다운로드 이어받기

  ```bash
  wget -c https://example.com/large.iso
  ```

  - 사이트 전체 다운로드

  ```bash
  wget -r -np -l 3 https://example.com/data/
  ```

### 5. 비교 정리

| 기능              | cURL                          | wget                    |
| ----------------- | ----------------------------- | ----------------------- |
| 주 용도           | API 호출, 데이터 전송         | 파일 다운로드           |
| 다운로드 이어받기 | ❌ (기본 지원 안함)           | ✅ `-c` 지원            |
| 재귀 다운로드     | ❌ 지원 안함                  | ✅ `-r` 옵션으로 가능   |
| 업로드            | ✅ 지원 (`-F` 등)             | ❌ 거의 사용 안 됨      |
| 스크립트 활용     | API/토큰 인증, JSON 처리 강함 | 대량 파일 다운로드 강함 |

- curl: API 서버 테스트, CI/CD 파이프라인에서 요청 검증에 활용

- wget: 대용량 데이터셋, OS 이미지, 문서 자료 다운로드에 자주 사용
