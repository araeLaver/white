# 화이트해커 실무 스킬 정리

> 실제 모의해킹/버그바운티에서 사용하는 스킬

---

## 1. 정보 수집 (Reconnaissance)

### 수동 정보 수집

| 스킬 | 설명 | 도구/방법 |
|------|------|-----------|
| WHOIS 조회 | 도메인 소유자, 등록 정보 | whois, who.is |
| DNS 조회 | 서브도메인, 메일서버, IP | nslookup, dig |
| 검색 엔진 활용 | 노출된 정보 수집 | Google Dork |
| 기술 스택 파악 | 서버, 프레임워크, CMS | Wappalyzer, BuiltWith |

**Google Dork 예시:**
```
site:target.com filetype:pdf
site:target.com inurl:admin
site:target.com "index of"
site:target.com ext:sql | ext:db
```

### 능동 정보 수집

| 스킬 | 설명 | 도구 |
|------|------|------|
| 포트 스캔 | 열린 포트, 서비스 탐지 | Nmap |
| 디렉토리 스캔 | 숨겨진 경로 탐색 | ffuf, Gobuster |
| 서브도메인 열거 | 하위 도메인 탐색 | Subfinder, Amass |
| 기술 핑거프린팅 | 버전 정보 수집 | Nmap -sV, WhatWeb |

---

## 2. 웹 취약점 공격

### SQL Injection

```
사용 시점: 로그인, 검색, 파라미터가 DB와 연동될 때

테스트 방법:
1. 싱글쿼터(') 입력 → 에러 확인
2. OR 조건 삽입 → 인증 우회
3. UNION SELECT → 데이터 추출

필수 스킬:
- 수동 테스트 (Burp Repeater)
- SQLMap 자동화
- WAF 우회 기법
```

### XSS (Cross-Site Scripting)

```
사용 시점: 사용자 입력이 화면에 출력될 때

테스트 방법:
1. <script>alert(1)</script> 삽입
2. 이벤트 핸들러 시도 <img onerror=alert(1)>
3. 필터 우회 시도

필수 스킬:
- 반사형/저장형/DOM 구분
- 필터 우회 페이로드 작성
- 쿠키 탈취 PoC
```

### 인증/인가 취약점

```
사용 시점: 로그인, 권한 체크 기능

테스트 방법:
1. 브루트포스 (계정 잠금 없으면)
2. 세션 토큰 예측 가능성
3. 권한 없이 타인 데이터 접근 (IDOR)
4. JWT 조작

필수 스킬:
- Burp Intruder 브루트포스
- 세션/토큰 분석
- 권한 우회 테스트
```

### SSRF (Server-Side Request Forgery)

```
사용 시점: URL을 파라미터로 받는 기능

테스트 방법:
1. 내부 IP 접근 시도 (127.0.0.1, 192.168.x.x)
2. 클라우드 메타데이터 접근 (169.254.169.254)
3. 내부 포트 스캔

필수 스킬:
- URL 파라미터 식별
- 필터 우회 (IP 인코딩)
- 클라우드 환경 이해
```

### 파일 업로드 취약점

```
사용 시점: 파일 업로드 기능

테스트 방법:
1. 웹쉘 업로드 시도 (.php, .jsp)
2. 확장자 우회 (.php.jpg, .pHp)
3. Content-Type 변조
4. 매직바이트 조작

필수 스킬:
- 웹쉘 작성/사용
- MIME 타입 이해
- 파일 검증 우회
```

---

## 3. 네트워크/시스템

### 포트 스캔 및 서비스 분석

```bash
# 기본 스킬
nmap -sV -sC target.com        # 서비스 버전 + 기본 스크립트
nmap -p- --min-rate=1000 target # 전체 포트 빠른 스캔

# 결과 해석
PORT     STATE SERVICE VERSION
22/tcp   open  ssh     OpenSSH 7.9
80/tcp   open  http    Apache 2.4.38
443/tcp  open  https   nginx 1.14
3306/tcp open  mysql   MySQL 5.7
```

### 권한 상승 (Privilege Escalation)

```
Linux:
- SUID 바이너리 탐색
- sudo 권한 확인
- 크론잡 분석
- 커널 익스플로잇

Windows:
- 서비스 권한 오류
- 레지스트리 취약점
- UAC 우회
```

---

## 4. 도구 활용 스킬

### Burp Suite (핵심!)

| 기능 | 용도 | 숙련도 필요 |
|------|------|-------------|
| Proxy | 요청 가로채기/변조 | ★★★★★ |
| Repeater | 요청 반복 테스트 | ★★★★★ |
| Intruder | 브루트포스, 퍼징 | ★★★★☆ |
| Decoder | 인코딩/디코딩 | ★★★☆☆ |
| Comparer | 응답 비교 분석 | ★★★☆☆ |

### 명령어 도구

```bash
# 필수 숙달
curl        # HTTP 요청
nmap        # 포트 스캔
ffuf        # 디렉토리/퍼징
sqlmap      # SQLi 자동화

# 자주 사용
nikto       # 웹 취약점 스캔
hydra       # 브루트포스
hashcat     # 패스워드 크랙
```

---

## 5. 코드 분석 (백엔드 개발자 강점)

### 취약한 코드 패턴 인식

**SQL Injection:**
```java
// 취약
String query = "SELECT * FROM users WHERE id = " + userId;

// 안전
PreparedStatement stmt = conn.prepareStatement("SELECT * FROM users WHERE id = ?");
stmt.setInt(1, userId);
```

**XSS:**
```javascript
// 취약
document.innerHTML = userInput;

// 안전
document.textContent = userInput;
```

**Command Injection:**
```python
# 취약
os.system("ping " + userInput)

# 안전
subprocess.run(["ping", userInput], shell=False)
```

**Path Traversal:**
```java
// 취약
File file = new File("/uploads/" + filename);

// 안전
Path path = Paths.get("/uploads/", filename).normalize();
if (!path.startsWith("/uploads/")) throw new Exception();
```

### 코드 오디팅 도구

```
- Semgrep: 패턴 기반 취약점 탐지
- CodeQL: 고급 코드 분석
- SonarQube: 종합 품질/보안 분석
```

---

## 6. 보고서 작성

### 취약점 보고서 구조

```
1. 요약 (Executive Summary)
   - 발견된 취약점 수
   - 위험도 분포

2. 취약점 상세
   - 제목: [위험도] 취약점 유형
   - 위치: URL, 파라미터
   - 설명: 무엇이 문제인가
   - 재현 단계: 1, 2, 3...
   - 영향: 어떤 피해가 가능한가
   - 권고사항: 어떻게 수정해야 하나
   - 참고: OWASP, CVE 등

3. PoC (Proof of Concept)
   - 스크린샷
   - HTTP 요청/응답
   - 공격 코드
```

### 위험도 분류 (CVSS 기반)

```
Critical (9.0-10.0): RCE, 인증 우회, DB 전체 탈취
High (7.0-8.9): SQLi, 권한 상승, 민감정보 노출
Medium (4.0-6.9): XSS, CSRF, 정보 노출
Low (0.1-3.9): 정보성 취약점, 설정 미흡
```

---

## 7. 실무 워크플로우

### 웹 모의해킹 순서

```
1. 범위 확인
   └── 테스트 대상, 제외 대상, 기간

2. 정보 수집 (1-2일)
   ├── 서브도메인 열거
   ├── 포트 스캔
   ├── 디렉토리 스캔
   └── 기술 스택 파악

3. 취약점 탐지 (3-5일)
   ├── Burp로 모든 기능 탐색
   ├── 인증/인가 테스트
   ├── 입력값 검증 테스트
   └── 비즈니스 로직 테스트

4. 익스플로잇 (1-2일)
   ├── 취약점 확인
   ├── PoC 작성
   └── 영향도 측정

5. 보고서 작성 (1-2일)
   └── 재현 가능한 상세 보고서
```

---

## 스킬 체크리스트

### 필수 (버그바운티/취업 기준)

- [ ] Burp Suite 능숙 사용
- [ ] SQL Injection 수동 테스트
- [ ] XSS 페이로드 작성 및 우회
- [ ] 인증/인가 취약점 탐지
- [ ] IDOR 테스트
- [ ] Nmap 포트 스캔 및 해석
- [ ] 디렉토리 브루트포스
- [ ] 취약점 보고서 작성

### 중급

- [ ] SSRF 테스트 및 우회
- [ ] XXE 익스플로잇
- [ ] JWT 취약점 분석
- [ ] 파일 업로드 우회
- [ ] SQLMap 고급 사용
- [ ] 소스코드 취약점 분석

### 고급

- [ ] 역직렬화 공격
- [ ] 프로토타입 오염
- [ ] 레이스 컨디션
- [ ] 캐시 포이즈닝
- [ ] 웹소켓 취약점
- [ ] GraphQL 취약점

---

## 요약: 당장 익혀야 할 것

```
1순위 (이번 주)
├── Burp Suite 설치 + 프록시 설정
├── PortSwigger Academy 가입
└── SQL Injection 첫 랩 완료

2순위 (이번 달)
├── SQLi, XSS Apprentice 랩 전부
├── Nmap 기본 스캔
└── DVWA Low 레벨 실습

3순위 (3개월 내)
├── PortSwigger 50% 완료
├── HackTheBox 시작
└── 버그바운티 첫 리포트
```
