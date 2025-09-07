grep (Global Regular Expression Print)

1. 개요

   - 텍스트 검색 도구
   - 파일이나 출력(stream)에서 특정 문자열이나 정규표현식 패턴을 찾아주는 명령어.
   - 기본 문법:

   ```bash
   grep [옵션] "검색패턴" 파일명
   ```

   ```bash
   grep "apple" fruits.txt
   # ruits.txt 파일에서 “apple”이 들어간 줄만 출력
   ```

2. 자주 쓰는 옵션

   - -i : 대소문자 구분하지 않음 (case-insensitive)
   - -v : 반대로 검색 → 지정한 패턴이 없는 줄만 출력
   - -r 또는 -R : 하위 디렉토리까지 재귀적으로 검색
   - -l : 파일 이름만 출력 (패턴이 포함된 파일 목록)
   - -n : 검색 결과 줄 번호 함께 출력
   - -c : 일치하는 줄 개수 출력

3. 정규 표현식 (Regular Expressions)
   - grep은 기본적으로 정규표현식을 지원 → 복잡한 패턴 매칭 가능
   - 기본은 basic regex
   - 확장 정규표현식(ERE)을 쓰려면 -E 옵션 사용하거나 egrep 명령 사용
   ```bash
   # apple 또는 banana 가 포함된 줄 검색
   grep -E "apple|banana" fruits.txt
   egrep "apple|banana" fruits.txt
   ```
4. 활용 예시
   ```bash
   # 1) error 로그 찾기
    grep "error" /var/log/syslog
    # 2) error 로그 개수 세기
    grep -c "error" /var/log/syslog
    # 3) 소문자/대문자 구분 없이 검색
    grep -i "warning" /var/log/syslog
    # 4) 특정 패턴 없는 줄만 보기
    grep -v "INFO" /var/log/syslog
    # 5) 여러 디렉토리 파일에서 키워드 검색
    grep -rn "password" /etc/
   ```
