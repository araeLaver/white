# 실습 환경 구축 가이드

> 안전한 해킹 실습 환경 만들기

## 개요

**절대 규칙:** 허가 없이 실제 시스템 공격 금지!

실습 환경 옵션:
1. **온라인 플랫폼** - 가장 쉬움 (PortSwigger, HackTheBox)
2. **Docker** - 로컬에서 취약한 앱 실행
3. **가상머신** - Kali Linux + 취약한 VM

---

## 1. 온라인 실습 플랫폼 (권장 시작점)

### PortSwigger Web Security Academy

```
URL: https://portswigger.net/web-security

특징:
- 무료
- 체계적인 커리큘럼
- 난이도별 랩 제공
- 솔루션 제공

시작 방법:
1. 계정 생성
2. 랩 선택
3. "Access the lab" 클릭
4. Burp Suite로 실습
```

### HackTheBox

```
URL: https://www.hackthebox.com

특징:
- 실제 서버 해킹 경험
- 난이도 다양
- Retired 머신 무료 (풀이 공개)

시작 방법:
1. 계정 생성
2. VPN 연결 (OpenVPN 파일 다운로드)
3. Starting Point부터 시작 권장
```

### TryHackMe

```
URL: https://tryhackme.com

특징:
- 입문자 친화적
- 가이드형 학습
- 무료 룸 다수

추천 학습 경로:
1. Pre Security
2. Complete Beginner
3. Web Fundamentals
```

---

## 2. Docker 환경 (로컬 실습)

### Docker 설치

**Windows:**
```
1. Docker Desktop 다운로드
   https://www.docker.com/products/docker-desktop

2. 설치 후 WSL2 백엔드 활성화

3. 확인
   docker --version
```

### DVWA (Damn Vulnerable Web Application)

```bash
# 실행
docker run -d -p 80:80 vulnerables/web-dvwa

# 접속
http://localhost

# 로그인
ID: admin
PW: password

# 설정
DVWA Security → Low로 설정 (처음엔)
```

**DVWA 실습 체크리스트:**
- [ ] Brute Force
- [ ] Command Injection
- [ ] CSRF
- [ ] File Inclusion
- [ ] File Upload
- [ ] SQL Injection
- [ ] SQL Injection (Blind)
- [ ] XSS (DOM)
- [ ] XSS (Reflected)
- [ ] XSS (Stored)

### bWAPP

```bash
# 실행
docker run -d -p 8080:80 raesene/bwapp

# 접속
http://localhost:8080/install.php  # 초기 설정
http://localhost:8080

# 로그인
ID: bee
PW: bug
```

### OWASP Juice Shop

```bash
# 실행
docker run -d -p 3000:3000 bkimminich/juice-shop

# 접속
http://localhost:3000

# 특징: 현대적인 웹앱 (Angular 기반)
# 100개 이상의 챌린지
```

### WebGoat

```bash
# 실행
docker run -d -p 8081:8080 -p 9090:9090 webgoat/webgoat

# 접속
http://localhost:8081/WebGoat

# 특징: 학습 가이드 포함
```

### 전체 실습 환경 (docker-compose)

`labs/docker-compose.yml` 파일 생성:

```yaml
version: '3'
services:
  dvwa:
    image: vulnerables/web-dvwa
    ports:
      - "80:80"

  juiceshop:
    image: bkimminich/juice-shop
    ports:
      - "3000:3000"

  webgoat:
    image: webgoat/webgoat
    ports:
      - "8081:8080"
      - "9090:9090"
```

```bash
# 전체 실행
docker-compose up -d

# 전체 중지
docker-compose down
```

---

## 3. 가상머신 환경 (고급)

### Kali Linux 설치

**옵션 1: VirtualBox**
```
1. VirtualBox 설치
   https://www.virtualbox.org/

2. Kali Linux OVA 다운로드
   https://www.kali.org/get-kali/#kali-virtual-machines

3. VirtualBox → 가져오기 → OVA 선택

4. 기본 로그인
   ID: kali
   PW: kali
```

**옵션 2: WSL2 (Windows)**
```powershell
# PowerShell 관리자 권한
wsl --install -d kali-linux

# Kali 도구 설치
sudo apt update
sudo apt install kali-linux-headless
```

### Kali 필수 도구 확인

```bash
# 이미 설치된 도구
burpsuite
nmap
sqlmap
ffuf
gobuster
nikto
hydra
john
hashcat
metasploit-framework
wireshark
```

### 취약한 VM (VulnHub)

```
URL: https://www.vulnhub.com/

추천 입문 머신:
1. Kioptrix Level 1
2. Mr-Robot
3. DC-1
4. Basic Pentesting

사용법:
1. OVA 다운로드
2. VirtualBox에서 가져오기
3. Kali와 같은 네트워크 설정
4. 해킹 시작
```

---

## 4. 네트워크 구성

### 격리된 실습 네트워크

```
VirtualBox 네트워크 설정:

1. Host-Only 네트워크 생성
   - VirtualBox → 파일 → 호스트 네트워크 관리자
   - 새 네트워크 생성 (예: 192.168.56.0/24)

2. VM 네트워크 설정
   - VM 설정 → 네트워크
   - 어댑터 1: NAT (인터넷용)
   - 어댑터 2: Host-Only (실습용)

결과:
┌─────────────┐     ┌─────────────┐
│   Kali      │────▶│ 취약한 VM   │
│192.168.56.10│     │192.168.56.20│
└─────────────┘     └─────────────┘
      │
      ▼
  인터넷 (NAT)
```

---

## 5. 브라우저 설정

### Firefox 프로필 (해킹 전용)

```
1. Firefox 실행
2. about:profiles 접속
3. "새 프로필 만들기" → "Hacking"

설정:
- 프록시: 127.0.0.1:8080 (Burp)
- 인증서: Burp CA 설치
- 확장: FoxyProxy, Wappalyzer
```

### 추천 확장 프로그램

```
1. FoxyProxy Standard
   - 프록시 빠른 전환

2. Wappalyzer
   - 기술 스택 탐지

3. Cookie-Editor
   - 쿠키 확인/수정

4. HackTools
   - 페이로드 빠른 접근
```

---

## 6. 실습 순서 권장

### 1주차: 환경 구축
```
- [ ] Docker Desktop 설치
- [ ] DVWA 실행 및 접속 확인
- [ ] Burp Suite 설치 및 프록시 설정
- [ ] Firefox 해킹 프로필 생성
```

### 2주차: DVWA 실습 (Low)
```
- [ ] SQL Injection
- [ ] XSS (Reflected)
- [ ] XSS (Stored)
- [ ] Command Injection
```

### 3주차: PortSwigger 시작
```
- [ ] 계정 생성
- [ ] SQL Injection 첫 랩 완료
- [ ] XSS 첫 랩 완료
```

### 4주차 이후: 병행 학습
```
- DVWA → Medium → High 난이도
- PortSwigger 랩 지속
- HackTheBox Starting Point
```

---

## 트러블슈팅

### Docker 문제

```bash
# 포트 충돌
docker ps  # 실행 중인 컨테이너 확인
docker stop <container_id>

# 이미지 재시작
docker restart <container_id>

# 전체 정리
docker system prune -a
```

### Burp 프록시 문제

```
1. 인증서 오류
   → Burp CA 인증서 재설치

2. 연결 안 됨
   → 프록시 포트 확인 (8080)
   → 방화벽 확인

3. HTTPS 안 됨
   → 인증서 신뢰 설정 확인
```

### VirtualBox 문제

```
1. VM 시작 안 됨
   → BIOS에서 VT-x 활성화

2. 네트워크 연결 안 됨
   → 어댑터 설정 확인
   → 방화벽 확인
```

---

## 빠른 시작 (요약)

**최소 설정 (5분):**
```bash
# 1. Docker 설치 (이미 있다면 생략)

# 2. DVWA 실행
docker run -d -p 80:80 vulnerables/web-dvwa

# 3. 접속
http://localhost
# admin / password

# 4. Burp Suite Community 설치

# 5. 실습 시작!
```

---

## 다음 단계

환경 구축이 완료되면:
1. [01-fundamentals.md](./01-fundamentals.md)부터 학습 시작
2. DVWA에서 각 취약점 실습
3. PortSwigger 랩 병행
