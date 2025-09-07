1. Crontab 개요
   - crontab은 리눅스에서 주기적으로 실행되는 작업(Cron Job) 을 관리하는 명령어.
   - 반복되는 작업을 자동화하는 데 사용됨.
   - 예: 백업, 로그 정리, 시스템 유지보수, 특정 시간에 스크립트 실행 등
   - 기능: 생성(create), 수정(edit), 확인(view), 삭제(delete)

⸻

2. 주요 특징
   - User-Specific Scheduling: 사용자별 개별 스케줄 관리 가능
   - Flexible Scheduling: 분/시/일/월/요일 단위로 자유롭게 설정
   - CLI 기반: 터미널에서 간단하게 관리 가능
   - 보안/권한 관리: 특정 사용자만 Cron Job 생성·수정 가능

⸻

3. Crontab 자주 쓰는 옵션

   - crontab -e : crontab 수정
   - crontab -l : crontab 목록 출력
   - crontab -r : crontab 삭제
   - crontab -u <user> : 특정 사용자 crontab 관리 (관리자 권한 필요)

4. Crontab 파일 형식

각 Job은 다음과 같은 6개 항목으로 구성됨:

```
분(0-59) 시(0-23) 일(1-31) 월(1-12) 요일(0-7) 실행할 명령어

```

---

5. 특수 문자
   - \* : 모든 값
   - / : n 간격 (예: \*/10 → 10분마다)
   - , : 여러 값 지정 (예: 1,15 → 1일과 15일)
   - \- : 범위 지정 (예: 1-5 → 월~금)

---

6. 예시

   - \* \* \* \* \* echo "This runs every minute" → 매 분마다 실행
   - 30 14 \* \* \* /path/to/command → 매일 오후 2시 30분 실행
   - 0 0 \* \* 0 /path/to/backup → 매주 일요일 자정 실행
   - 0 9-17 \* \* 1-5 /path/to/task → 평일 오전 9시~오후 5시 실행
   - \*/10 \* \* \* \* /path/to/script → 10분마다 실행

7. Cron 데몬 관리
   - 시작: /sbin/service cron start
   - 확인: ps -ef | grep cron

---

8. Cron Job 관리 명령어 정리

```bash
# Crontab 수정
crontab -e

# Cron Job 확인
crontab -l

# Cron Job 삭제
crontab -r

# 다른 사용자 Crontab 관리
crontab -u other_user -e

```

--- 간단 실습

```bash
# 크론 데몬이 실행 중인지 확인
ps -ef | grep cron

# 실행 중이 아니라면 시작
sudo service cron start
```

- Crontab 파일 열기

```bash
crontab -e
```

- 매 1분마다 메시지 출력

```bash
* * * * * echo "Hello Crontab!" >> ~/cron_test.log
```

- 확인
  - tail 은 파일의 끝부분을 출력하는 명령어
    - \-n <숫자> : 마지막 N줄 출력
    - \-f : 파일에 새로운 내용이 추가될 때 실시간으로 출력

```
tail -f ~/cron_test.log
```

- 삭제

```bash
crontab -r
```
