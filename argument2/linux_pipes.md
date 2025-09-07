## Linux Pipe (파이프) 정리

### 1. Pipe 개념

- Pipe(파이프): 한 명령어의 출력(stdout) 을 다른 명령어의 입력(stdin) 으로 바로 연결하는 기능.
- 기호: |
- 목적: 여러 단순 명령을 조합해 복잡한 작업을 효율적으로 처리.

---

### 2. 동작 원리

- 파이프는 중간 파일 없이 실시간으로 데이터 전달.
- 장점: 빠르고 간단하며 디스크 낭비 없음.

---

### 3. 기본 예시

```bash
ls | grep "txt"
```

- ls: 현재 디렉토리 파일 목록 출력
- grep "txt": “txt” 포함된 결과만 필터링

---

### 4. 복합 예시

```bash
ps aux | grep httpd | awk '{print $2}'
```

- ps aux: 실행 중인 프로세스 목록 출력
- grep httpd: httpd 관련 프로세스만 추출
- awk '{print $2}': 두 번째 컬럼(PID)만 출력

5. 파이프의 장점

   1. 효율성 (Efficiency)

   - 파일에 쓰지 않고 바로 다음 명령으로 전달 → 속도 ↑

   2. 유연성 (Flexibility)

   - 작은 도구들을 조합해 강력한 기능 구현 (유닉스 철학)

   3. 저장 공간 절약 (Reduction in Storage)

   - 임시 파일 불필요 → 디스크 낭비 감소

6. 자주 쓰는 파이프 명령어 패턴 5가지

- 로그 파일에서 특정 키워드 찾기(시스템 로그에서 “error”가 포함된 줄만 출력)
  ```bash
  cat /var/log/syslog | grep "error"
  ```
- 특정 컬럼 추출(sshd 프로세스의 PID만 출력)
  ```bash
   ps aux | grep sshd | awk '{print $2}'
  ```
- 결과 줄 수 세기

  ```bash
  cat access.log | awk '{print $1}' | sort | uniq -c | sort -nr
  ```

- 실시간 모니터링 + 필터
  ```bash
  tail -f /var/log/syslog | grep "warning"
  ```
