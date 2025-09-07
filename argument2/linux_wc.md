wc (word count)

1. 개요

- wc 는 파일이나 입력 데이터를 읽고, 그 안의 통계 정보를 출력하는 명령어.
- 기본적으로 보여주는 것:
- 줄(line) 수
- 단어(word) 수
- 바이트(byte)/문자(character) 수
- 파일을 지정하지 않으면 표준 입력(stdin) 을 받아서 계산.

⸻

2. 주요 옵션

- -l : 줄(line) 개수
- -w : 단어(word) 개수
- -c : 바이트(byte) 개수
- -m : 문자(character) 개수
- -L : 가장 긴 줄의 길이

3. 사용 예시

```bash
# 1) 파일의 줄, 단어, 바이트 수 출력
wc file.txt
# 결과: 8 14 84 file.txt
# (8줄, 14단어, 84바이트)

# 2) 여러 파일 통계 + 합계
wc file.txt file1.txt
# 결과:
#  8 14  84 file.txt
#  4 12  45 file1.txt
# 12 26 129 total

# 3) 문자열을 직접 표준 입력으로 전달
echo "hello world" | wc
# 결과: 1  2  12
# (1줄, 2단어, 12바이트)
```

4. 활용 팁
   - 에러 발생 횟수 세기
   ```bash
   grep "ERROR" /var/log/syslog | wc -l
   ```
   - 코드 라인 수 세기
   ```bash
   wc -l *.py
   ```
