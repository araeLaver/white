# Phase 1: 기초 다지기

> 보안 전문가가 되기 위한 필수 기반 지식

## 개요

백엔드 개발자라면 이미 많은 부분을 알고 있지만, **공격자 관점**에서 다시 이해해야 합니다.

---

## 1. 네트워크 기초

### 왜 필요한가?

- 패킷 분석으로 취약점 발견
- 네트워크 기반 공격 이해 (MITM, ARP Spoofing)
- 방화벽 우회 기법 이해

### 필수 개념

```
OSI 7계층
├── 7. Application  (HTTP, DNS, FTP)
├── 6. Presentation (SSL/TLS, 암호화)
├── 5. Session      (세션 관리)
├── 4. Transport    (TCP, UDP, 포트)
├── 3. Network      (IP, 라우팅)
├── 2. Data Link    (MAC, ARP)
└── 1. Physical     (케이블, 신호)
```

### 학습 항목

| 항목 | 내용 | 보안 관점 |
|------|------|-----------|
| TCP 3-way handshake | SYN → SYN-ACK → ACK | SYN Flood 공격 이해 |
| TCP 플래그 | SYN, ACK, FIN, RST, PSH | 포트 스캔 기법 |
| IP 주소 체계 | IPv4, 서브넷, CIDR | 네트워크 스캔 범위 |
| DNS | 도메인 → IP 변환 | DNS Spoofing, Zone Transfer |
| ARP | IP → MAC 변환 | ARP Spoofing, MITM |

### 실습

**1) Wireshark로 패킷 캡처**
```bash
# 설치 후 실행
# 브라우저에서 HTTP 사이트 접속
# 패킷 필터: http
# 요청/응답 내용 확인
```

**2) 기본 네트워크 명령어**
```bash
# Windows
ipconfig /all          # 네트워크 설정 확인
netstat -an            # 열린 포트 확인
tracert google.com     # 경로 추적
nslookup google.com    # DNS 조회

# Linux
ifconfig / ip addr
netstat -tulpn
traceroute google.com
dig google.com
```

### 학습 리소스

- 책: "후니의 쉽게 쓴 네트워킹"
- 영상: NetworkChuck (YouTube)
- 실습: Wireshark 공식 샘플 패킷 분석

---

## 2. 리눅스 시스템

### 왜 필요한가?

- 대부분의 서버가 리눅스 기반
- 해킹 도구 대부분 리눅스용
- 권한 상승 공격 이해

### 필수 개념

```
리눅스 파일 시스템
├── /etc/passwd     # 사용자 정보 (취약점 탐지용)
├── /etc/shadow     # 패스워드 해시 (탈취 대상)
├── /var/log/       # 로그 (흔적 분석)
├── /tmp/           # 임시 파일 (악성코드 업로드)
└── /home/          # 사용자 홈 (민감 정보)
```

### 학습 항목

| 영역 | 명령어 | 보안 관점 |
|------|--------|-----------|
| 파일 권한 | chmod, chown, ls -la | 권한 상승, 설정 오류 |
| 프로세스 | ps, top, kill | 악성 프로세스 탐지 |
| 사용자 | whoami, id, sudo | 권한 확인 |
| 네트워크 | netstat, ss, curl | 연결 상태 확인 |
| 검색 | find, grep, locate | 민감 파일 탐색 |

### 권한 이해 (중요!)

```bash
-rwxr-xr-x 1 root root 12345 Jan 1 00:00 script.sh
│││ │││ │││
│││ │││ └── Others: r-x (읽기, 실행)
│││ └───── Group:  r-x (읽기, 실행)
└──────── Owner:  rwx (읽기, 쓰기, 실행)

# SUID 비트 (권한 상승 핵심)
-rwsr-xr-x  # 's'가 있으면 실행 시 소유자 권한으로 실행
```

### 실습: OverTheWire Bandit

**필수 워게임** - SSH 접속하여 레벨별 문제 풀이

```bash
# Level 0 접속
ssh bandit0@bandit.labs.overthewire.org -p 2220
# Password: bandit0

# 목표: 다음 레벨 패스워드 찾기
```

**진행 체크리스트:**
- [ ] Level 0-10: 기본 명령어
- [ ] Level 11-20: 파일 처리, 인코딩
- [ ] Level 21-33: 스크립팅, 권한

### 학습 리소스

- 실습: [OverTheWire Bandit](https://overthewire.org/wargames/bandit/)
- 책: "리눅스 커맨드라인 완벽 입문서"
- 환경: WSL2 또는 VirtualBox + Ubuntu

---

## 3. 웹 기초 (심화)

### 개발자로서 이미 아는 것 vs 보안 관점

| 개발자 관점 | 보안 관점 |
|------------|-----------|
| HTTP 요청 보내기 | HTTP 요청 변조하기 |
| 쿠키로 세션 관리 | 쿠키 탈취/변조 |
| 인증 구현 | 인증 우회 |
| API 개발 | API 취약점 탐지 |

### HTTP 심화

**요청 구조 분석:**
```http
POST /login HTTP/1.1
Host: example.com
Content-Type: application/x-www-form-urlencoded
Cookie: session=abc123
Content-Length: 29

username=admin&password=1234
```

**공격 포인트:**
1. `POST /login` → 경로 변조, 메소드 변경
2. `Host:` → Host Header Injection
3. `Cookie:` → 세션 하이재킹
4. Body → SQL Injection, XSS

### 인증/인가 차이 (중요!)

```
인증 (Authentication): "너 누구야?"
├── 로그인
├── JWT 토큰
└── API Key

인가 (Authorization): "너 이거 해도 돼?"
├── 권한 체크
├── RBAC
└── IDOR 취약점 발생 지점
```

### 쿠키 vs 세션 vs 토큰

```
쿠키 (Cookie)
├── 클라이언트 저장
├── 자동 전송
└── 취약점: XSS로 탈취 가능 (HttpOnly 없으면)

세션 (Session)
├── 서버 저장
├── 세션 ID만 쿠키로 전달
└── 취약점: 세션 고정, 예측 가능한 ID

JWT (토큰)
├── 클라이언트 저장 (보통 localStorage)
├── 수동 전송 (Authorization 헤더)
└── 취약점: 알고리즘 변경, 시크릿 키 노출
```

### 실습

**브라우저 개발자 도구:**
1. Network 탭에서 요청/응답 분석
2. Application 탭에서 쿠키 확인/수정
3. Console에서 `document.cookie` 실행

---

## 체크리스트

### 1주차
- [ ] Wireshark 설치 및 패킷 캡처
- [ ] TCP 3-way handshake 패킷 직접 확인
- [ ] 기본 네트워크 명령어 실습

### 2주차
- [ ] OverTheWire Bandit Level 0-10 완료
- [ ] 리눅스 파일 권한 이해
- [ ] WSL2 또는 VM 환경 구축

### 3주차
- [ ] HTTP 요청/응답 구조 분석
- [ ] 브라우저 개발자 도구 활용
- [ ] 쿠키 vs 세션 vs 토큰 차이 이해

### 4주차
- [ ] Bandit Level 11-20 완료
- [ ] 기초 복습 및 정리
- [ ] Phase 2 준비

---

## 다음 단계

기초가 끝나면 [02-web-hacking.md](./02-web-hacking.md)로 이동하여 본격적인 웹 해킹을 시작합니다.
