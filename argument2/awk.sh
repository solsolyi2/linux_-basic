#!/usr/bin/env bash



# 텍스트 파일에서 1번째와 3번째 필드를 출력.
awk '{print $1, $3}' file1.txt  # 공백 탭 기준 기본 FS로 필드 분리

# 2번째 열의 모든 값을 더해 합계를 출력.
awk '{sum += $2} END {print sum}' file1.txt  # END 블록에서 누적 합계 출력

# 2번째 열의 값이 20보다 큰 행만 출력.
awk '$2 > 20' file1.txt  # 패턴/조건이 참인 레코드만 출력

# 사용자 지정 형식으로 1번째, 2번째 필드를 출력.
awk '{printf "Name: %s, Age: %d\n", $1, $2}' file1.txt  # printf 포맷 사용

# 특정 패턴에 매칭되는 줄만 출력(여기서는 "Admin" 포함 행).
awk '/Admin/ {print $0}' file1.txt  # $0은 한 줄 전체

# 2번째 열의 평균을 계산해 출력.
awk '{total += $2; count++} END {print "Average:", total/count}' file1.txt  # 평균 = 합/개수

# 콤마를 필드 구분자로 사용해 첫 번째 필드를 출력.
awk -F, '{print $1}' file.csv  # -F 는 입력 필드 구분자(FS) 설정

# 출력 필드 구분자(OFS)를 콤마로 지정해 출력 형식을 제어.
echo "a b c" | awk '{ OFS = ","; print $1, $2, $3 }'  # a,b,c 형태로 출력
# 예시 출력: a,b,c

# NR(현재 레코드 번호)을 함께 출력.
echo -e "line 1\nline 2\nline 3" | awk '{ print NR, $0 }'  # NR은 1부터 증가
# 예시 출력:
# 1 line 1
# 2 line 2
# 3 line 3

# 여러 처리를 한 번에: 2번째 열 총합과 평균을 모두 출력.
awk '{total += $2; count++} END {print "Total:", total; print "Average:", total/count}' file1.txt

# 셸 변수를 awk에 전달해 조건에 사용.
threshold=20 && awk -v thresh="$threshold" '$2 > thresh {print $0}' file1.txt  # -v로 변수 주입

# awk에는 sed처럼 인플레이스 옵션이 없으므로, 임시 파일로 리다이렉트 후 교체.
awk '$2 > 20 {print $0}' file1.txt > temp.txt && mv temp.txt file1.txt  # 조건 만족 행만 남김

# 1번째 열(이름)의 등장 횟수를 집계(연관 배열 사용).
awk '{names[$1]++} END {for (name in names) print name, names[name]}' file1.txt  # 해시맵 순회

# 유닉스 타임스탬프를 사람이 읽기 쉬운 시간으로 변환.
awk '{print strftime("%Y-%m-%d %H:%M:%S", $1)}' timestamps.txt  # gawk의 strftime 함수 사용
