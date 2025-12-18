# Phase 3: 도구 마스터

> 화이트해커 필수 도구 사용법

## 도구 우선순위

```
필수 (매일 사용)
├── Burp Suite     ★★★★★
├── Nmap           ★★★★☆
└── ffuf/Gobuster  ★★★★☆

중요 (자주 사용)
├── SQLMap         ★★★☆☆
├── Wireshark      ★★★☆☆
└── Nikto          ★★★☆☆

고급 (상황별)
├── Metasploit     ★★☆☆☆
├── Hydra          ★★☆☆☆
└── John/Hashcat   ★★☆☆☆
```

---

## 1. Burp Suite (가장 중요!)

### 설치

```
1. https://portswigger.net/burp/communitydownload
2. Community Edition 다운로드 (무료)
3. 설치 후 실행
```

### 기본 설정

**프록시 설정:**
```
1. Burp → Proxy → Options
2. Interface: 127.0.0.1:8080

브라우저 프록시 설정:
- Firefox: Settings → Network → Manual Proxy → 127.0.0.1:8080
- Chrome: FoxyProxy 확장 프로그램 사용 권장
```

**HTTPS 인증서:**
```
1. 브라우저에서 http://burp 접속
2. CA Certificate 다운로드
3. 브라우저에 인증서 설치
   Firefox: Settings → Certificates → Import
```

### 핵심 기능

#### 1) Proxy (요청 가로채기)

```
Intercept 탭:
- Intercept is on: 요청 가로채기
- Forward: 요청 전송
- Drop: 요청 차단

요청 수정:
1. 가로챈 요청에서 파라미터 변경
2. Forward로 전송
3. 응답 확인
```

#### 2) Repeater (요청 반복 전송)

```
1. Proxy → HTTP history에서 요청 선택
2. 우클릭 → Send to Repeater (Ctrl+R)
3. Repeater 탭에서 요청 수정
4. Send 버튼으로 전송
5. 응답 분석

활용:
- SQLi 페이로드 테스트
- 파라미터 변조
- 응답 비교
```

#### 3) Intruder (자동화 공격)

```
1. 요청 선택 → Send to Intruder (Ctrl+I)
2. Positions 탭: 공격 지점 선택 (§ 표시)
3. Payloads 탭: 페이로드 설정
4. Start attack

공격 타입:
- Sniper: 단일 위치, 순차 대입
- Battering ram: 모든 위치에 동일 값
- Pitchfork: 병렬 대입
- Cluster bomb: 모든 조합
```

**브루트포스 예시:**
```
Position: username=admin&password=§test§

Payload:
- Payload type: Simple list
- Load: passwords.txt

Options:
- Grep - Match: "Login successful"
```

#### 4) Decoder (인코딩/디코딩)

```
입력값 → 디코딩/인코딩

지원 형식:
- URL encoding
- Base64
- HTML entities
- Hex
- ASCII Hex
```

#### 5) Comparer (응답 비교)

```
1. 두 응답을 각각 Send to Comparer
2. Comparer 탭에서 Words 또는 Bytes 비교
3. 차이점 하이라이트

활용:
- Blind SQLi 응답 차이 분석
- 인증 우회 시도 결과 비교
```

### 실습 워크플로우

```
1. 타겟 사이트 접속 (프록시 통해)
2. HTTP history에서 흥미로운 요청 찾기
3. Repeater로 전송
4. 파라미터 변조 테스트
5. 취약점 발견 시 Intruder로 자동화
```

---

## 2. Nmap (네트워크 스캐너)

### 설치

```bash
# Windows
https://nmap.org/download.html

# Linux
sudo apt install nmap

# macOS
brew install nmap
```

### 기본 스캔

```bash
# 기본 스캔 (상위 1000 포트)
nmap 192.168.1.1

# 특정 포트
nmap -p 80,443,8080 192.168.1.1

# 포트 범위
nmap -p 1-65535 192.168.1.1

# 전체 포트 + 서비스 버전
nmap -p- -sV 192.168.1.1
```

### 스캔 타입

```bash
# TCP SYN 스캔 (기본, 빠름)
nmap -sS 192.168.1.1

# TCP Connect 스캔 (권한 필요 없음)
nmap -sT 192.168.1.1

# UDP 스캔 (느림)
nmap -sU 192.168.1.1

# 서비스 버전 탐지
nmap -sV 192.168.1.1

# OS 탐지
nmap -O 192.168.1.1

# 스크립트 스캔 (취약점 탐지)
nmap -sC 192.168.1.1
```

### 실전 명령어

```bash
# 웹 서버 종합 스캔
nmap -sV -sC -p 80,443,8080,8443 target.com

# 전체 포트 빠른 스캔
nmap -p- --min-rate=1000 target.com

# 취약점 스캔
nmap --script vuln target.com

# 출력 저장
nmap -oN output.txt target.com    # 일반
nmap -oX output.xml target.com    # XML
nmap -oA output target.com        # 모든 형식
```

### NSE 스크립트

```bash
# HTTP 관련
nmap --script http-enum target.com           # 디렉토리 열거
nmap --script http-vuln* target.com          # HTTP 취약점
nmap --script http-headers target.com        # 헤더 확인

# 인증 관련
nmap --script ssh-brute target.com           # SSH 브루트포스
nmap --script ftp-anon target.com            # FTP 익명 접속

# 스크립트 위치
/usr/share/nmap/scripts/
```

---

## 3. ffuf / Gobuster (디렉토리 브루트포스)

### ffuf 설치 및 사용

```bash
# 설치
go install github.com/ffuf/ffuf@latest

# 또는 바이너리 다운로드
https://github.com/ffuf/ffuf/releases
```

### 기본 사용법

```bash
# 디렉토리 스캔
ffuf -u http://target.com/FUZZ -w wordlist.txt

# 확장자 포함
ffuf -u http://target.com/FUZZ -w wordlist.txt -e .php,.html,.js

# 필터링 (404 제외)
ffuf -u http://target.com/FUZZ -w wordlist.txt -fc 404

# 응답 크기로 필터
ffuf -u http://target.com/FUZZ -w wordlist.txt -fs 1234

# 서브도메인 스캔
ffuf -u http://FUZZ.target.com -w subdomains.txt -H "Host: FUZZ.target.com"

# POST 파라미터 퍼징
ffuf -u http://target.com/login -X POST -d "user=admin&pass=FUZZ" -w passwords.txt
```

### Gobuster 사용

```bash
# 설치
go install github.com/OJ/gobuster/v3@latest

# 디렉토리 스캔
gobuster dir -u http://target.com -w wordlist.txt

# 확장자 포함
gobuster dir -u http://target.com -w wordlist.txt -x php,html

# DNS 서브도메인
gobuster dns -d target.com -w subdomains.txt
```

### 워드리스트

```
SecLists (필수!)
https://github.com/danielmiessler/SecLists

주요 리스트:
- Discovery/Web-Content/common.txt
- Discovery/Web-Content/directory-list-2.3-medium.txt
- Discovery/DNS/subdomains-top1million-5000.txt
- Passwords/Common-Credentials/10k-most-common.txt
```

---

## 4. SQLMap (SQL Injection 자동화)

### 설치

```bash
# Linux
sudo apt install sqlmap

# Windows/Mac
git clone https://github.com/sqlmapproject/sqlmap.git
python sqlmap.py
```

### 기본 사용

```bash
# GET 파라미터 테스트
sqlmap -u "http://target.com/page?id=1"

# POST 데이터
sqlmap -u "http://target.com/login" --data="user=test&pass=test"

# 쿠키 포함
sqlmap -u "http://target.com/page?id=1" --cookie="session=abc123"

# Burp 요청 파일 사용
sqlmap -r request.txt
```

### 데이터 추출

```bash
# DB 목록
sqlmap -u "http://target.com/page?id=1" --dbs

# 테이블 목록
sqlmap -u "http://target.com/page?id=1" -D database_name --tables

# 컬럼 목록
sqlmap -u "http://target.com/page?id=1" -D database_name -T table_name --columns

# 데이터 덤프
sqlmap -u "http://target.com/page?id=1" -D database_name -T table_name -C column1,column2 --dump
```

### 고급 옵션

```bash
# 레벨/리스크 높이기
sqlmap -u "URL" --level=5 --risk=3

# WAF 우회
sqlmap -u "URL" --tamper=space2comment

# OS 쉘 획득 (위험!)
sqlmap -u "URL" --os-shell
```

---

## 5. 기타 도구

### Nikto (웹 취약점 스캐너)

```bash
# 설치
sudo apt install nikto

# 기본 스캔
nikto -h http://target.com

# 특정 포트
nikto -h http://target.com -p 8080
```

### Hydra (브루트포스)

```bash
# SSH 브루트포스
hydra -l admin -P passwords.txt ssh://target.com

# HTTP POST 로그인
hydra -l admin -P passwords.txt target.com http-post-form "/login:user=^USER^&pass=^PASS^:Invalid"

# FTP
hydra -l admin -P passwords.txt ftp://target.com
```

### curl (HTTP 요청)

```bash
# GET 요청
curl http://target.com

# POST 요청
curl -X POST -d "user=admin&pass=test" http://target.com/login

# 헤더 포함
curl -H "Cookie: session=abc" http://target.com

# 응답 헤더 확인
curl -I http://target.com

# 프록시 통해 (Burp)
curl --proxy http://127.0.0.1:8080 http://target.com
```

---

## 도구 조합 워크플로우

### 웹 모의해킹 순서

```
1. 정보 수집
   └── nmap -sV -sC target.com

2. 디렉토리 열거
   └── ffuf -u http://target.com/FUZZ -w common.txt

3. 수동 탐색 (Burp)
   └── 모든 기능 사용, 요청 분석

4. 취약점 테스트 (Burp Repeater)
   └── SQLi, XSS 등 수동 테스트

5. 자동화 (필요시)
   └── SQLMap, Intruder

6. 보고서 작성
```

---

## 체크리스트

### Burp Suite
- [ ] 프록시 설정 완료
- [ ] HTTPS 인증서 설치
- [ ] Proxy → Repeater 워크플로우 익히기
- [ ] Intruder 브루트포스 실습
- [ ] PortSwigger 랩에서 Burp 활용

### Nmap
- [ ] 기본 스캔 (-sV, -sC)
- [ ] 전체 포트 스캔 (-p-)
- [ ] NSE 스크립트 사용

### ffuf/Gobuster
- [ ] SecLists 다운로드
- [ ] 디렉토리 브루트포스
- [ ] 서브도메인 열거

### SQLMap
- [ ] GET/POST 파라미터 테스트
- [ ] 데이터 덤프
- [ ] Burp 요청 파일 연동

---

## 다음 단계

도구에 익숙해졌다면 [04-lab-setup.md](./04-lab-setup.md)에서 실습 환경을 구축합니다.
