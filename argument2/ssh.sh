# ssh command
# SSH 기본 접속 명령 예시
ssh username@hostname  # 사용자@호스트로 SSH 접속

# ssh with custom port 2222
# 기본이 아닌 포트(여기선 2222)로 접속
ssh -p 2222 ubuntu@localhost  # 포트 2222로 로컬 ubuntu 계정 접속

# ssh key generation
# RSA 4096비트 SSH 키를 생성하여 지정 경로에 저장
ssh-keygen -t rsa -b 4096 -f ~/.ssh/custom_rsa_key  # 개인키/공개키 쌍 생성

# ssh key copy
# 공개키를 원격 서버의 authorized_keys에 복사(비밀번호 입력 후 키 기반 로그인 가능)
ssh-copy-id -p 2222 -i ~/.ssh/custom_rsa_key.pub ubuntu@localhost  # 포트 2222로 공개키 등록
# without ssh-copy-id
# ssh-copy-id 없이 수동으로 공개키를 authorized_keys에 추가
cat ~/.ssh/custom_rsa_key.pub | ssh -p 2222 ubuntu@localhost "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"  # 수동 등록

# ssh with private key
# 특정 개인키 파일을 사용해 SSH 접속
ssh -i ~/.ssh/custom_rsa_key -p 2222 ubuntu@localhost  # 지정 키로 접속

# scp
# 로컬 파일을 원격 호스트로 복사
scp localfile.txt username@hostname:/remote/directory/  # localfile.txt를 원격 디렉터리로 전송

# scp with custom port 2222
# 포트 2222로 scp 전송(참고: 포트 옵션은 대문자 -P 사용 권장)
scp -p 2222 localfile.txt username@hostname:/remote/directory/  # 커스텀 포트로 파일 전송

# sftp
# 대화형 SFTP 세션 시작
sftp username@hostname  # 원격 호스트에 SFTP 접속

# sftp with custom port 2222
# 포트 2222로 SFTP 접속
sftp -P 2222 username@hostname  # 커스텀 포트로 SFTP 접속

# logout from the ssh session
# 현재 셸(또는 SSH) 세션을 종료
exit  # 세션 종료
