#!/usr/bin/env bash

# 파일에서 첫 번째 "hello"만 "world"로 치환하여 출력
sed 's/hello/world/' file.txt  # 각 줄의 첫 번째 일치만 치환

# g 플래그로 한 줄 내 모든 "hello"를 "world"로 치환하여 출력
sed 's/hello/world/g' file.txt  # 전역 치환(global)

# "delete me"가 포함된 행을 삭제하여 출력
sed '/delete me/d' file.txt  # 패턴에 매칭되는 줄 제거

# -i 옵션으로 파일 내용을 직접 수정(인플레이스). 모든 "apple"을 "orange"로 바꿈
sed -i 's/apple/orange/g' file.txt  # 주의: macOS BSD sed는 -i 뒤에 백업확장자 필요

# 변경된 줄만 출력: -n으로 자동 출력 억제 + p 플래그로 치환된 줄만 표시
sed -n 's/apple/orange/p' file.txt  # 미치환 줄은 출력 안 함

# 파일의 첫 2줄만 출력(3번째 줄부터 끝까지 삭제하여 출력 효과)
sed '3,$ d' file.txt  # 3행부터 마지막($)까지 삭제

# 특정 패턴 포함 줄의 다음 줄에 텍스트 추가
sed '/insert_here/a New Line' file.txt  # insert_here가 있는 줄 아래에 "New Line" 삽입

# 특정 패턴 포함 줄의 이전 줄에 텍스트 삽입
sed '/insert_here/i New Line before' file.txt  # insert_here가 있는 줄 위에 삽입

# 여러 동작을 한 번에 실행: apple→orange 치환 후 "delete me" 포함 줄 삭제
sed -e 's/apple/orange/g' -e '/delete me/d' file.txt  # -e로 명령 누적

# 행 범위 지정 동작: 1행부터 3행까지 삭제
sed '1,3d' file.txt  # 범위 삭제(range delete)

# 대소문자 구분 없이 치환(GNU sed의 I 플래그 사용)
sed 's/apple/orange/gI' file.txt  # "Apple", "APPLE" 등도 매칭
