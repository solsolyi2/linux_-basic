## Bash Script 심화

### 1. 변수 (Using Variables)

```bash
#!/bin/bash

# 변수 정의
name="Alice"

# 변수 사용
echo "Hello, $name!"
```

- 변수명=값 형태로 정의 (공백 없음)

- $변수명 으로 호출

### 2. 조건문 (Conditional Statements)

```bash
#!/bin/bash
hour=$(date +%H)

if [ "$hour" -lt 12 ]; then
  echo "Good morning!"
elif [ "$hour" -lt 18 ]; then
  echo "Good afternoon!"
else
  echo "Good evening!"
fi
```

#### 1. 문자열 비교 연산자

- = 또는 == : 같음

- != : 다름

- -z : 비었는지 확인

- -n : 비어있지 않은지 확인

#### 2.숫자 비교 연산자

- -eq : 같음

- -ne : 다름

- -gt : 크다

- -ge : 크거나 같다

- -lt : 작다

- -le : 작거나 같다

#### 3.파일 테스트 연산자

- -f : 파일 존재 & 일반 파일 여부

- -d : 디렉토리 존재 여부

- -s : 파일 존재 & 비어있지 않음

- -r : 읽기 가능

- -w : 쓰기 가능

- -x : 실행 가능

### 3. 반복문 (Loops)

- for문

```bash
for i in 1 2 3 4 5; do
  echo "Number: $i"
done
```

- while문

```bash
counter=0
while [ "$counter" -lt 5 ]; do
  echo "Counter: $counter"
  counter=$((counter + 1))
done
```

4. 함수 (Functions)

```bash
#!/bin/bash

# 함수 정의
greet() {
  echo "Hello, $1!"
}

# 함수 호출
greet "Alice"
greet "Bob"
```

- $1, $2, … : 함수 인자

- 재사용 가능한 코드 블록 작성 가능

### 5. 에러 처리 (Error Handling)

````bash
#!/bin/bash

file="example.txt"

if [ ! -f "$file" ]; then
  echo "Error: $file does not exist!"
  exit 1   # 비정상 종료
fi

echo "$file exists."```
````

- exit 0 : 정상 종료

- exit 1 : 오류 발생 시 종료

### 정리 포인트

- 변수: 데이터 저장 및 활용

- 조건문: 문자열/숫자/파일 비교 가능

- 반복문: for, while로 반복 처리

- 함수: 코드 재사용성 향상

- 에러 처리: 파일/조건 확인 후 안전하게 종료
