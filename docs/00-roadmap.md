# 화이트해커 전향 로드맵

> 백엔드 개발자 8년차 → 화이트해커 전문가

## 폴더 구조

```
13.white/
├── docs/           # 학습 문서
│   ├── 00-roadmap.md        # 이 파일 (전체 로드맵)
│   ├── 01-fundamentals.md   # Phase 1: 기초
│   ├── 02-web-hacking.md    # Phase 2: 웹 해킹
│   ├── 03-tools.md          # Phase 3: 도구
│   └── 04-lab-setup.md      # 실습 환경 구축
├── labs/           # 실습 코드 및 환경
├── tools/          # 도구 설정 파일
└── notes/          # 개인 학습 노트
```

---

## 전체 로드맵 개요

### Phase 1: 기초 다지기 (1-2개월)

**목표:** 보안의 기반이 되는 네트워크, 리눅스, 웹 기초 확립

| 주차 | 학습 내용 | 결과물 |
|------|----------|--------|
| 1-2주 | 네트워크 기초 (TCP/IP, 패킷) | Wireshark 패킷 분석 실습 |
| 3-4주 | 리눅스 심화 | OverTheWire Bandit 완료 |
| 5-6주 | HTTP/웹 기초 | 브라우저 개발자도구 활용 |

**백엔드 개발자 강점:** 이미 HTTP, API, 서버 구조를 알고 있으므로 빠르게 진행 가능

---

### Phase 2: 웹 해킹 핵심 (3-4개월)

**목표:** OWASP Top 10 취약점 이해 및 실습

| 주차 | 취약점 | 실습 |
|------|--------|------|
| 1-2주 | SQL Injection | PortSwigger SQLi 랩 |
| 3-4주 | XSS (Stored, Reflected, DOM) | PortSwigger XSS 랩 |
| 5-6주 | CSRF, SSRF | PortSwigger 랩 |
| 7-8주 | Authentication 취약점 | 인증 우회 실습 |
| 9-10주 | Access Control, IDOR | 권한 상승 실습 |
| 11-12주 | XXE, Deserialization | 고급 취약점 |

**핵심 플랫폼:** [PortSwigger Web Security Academy](https://portswigger.net/web-security)

---

### Phase 3: 도구 숙달 (병행)

**필수 도구:**
1. **Burp Suite** - 웹 프록시 (가장 중요)
2. **Nmap** - 네트워크 스캔
3. **SQLMap** - SQL Injection 자동화
4. **ffuf/Gobuster** - 디렉토리 브루트포스

---

### Phase 4: 실전 경험 (6개월~)

1. **HackTheBox / TryHackMe** - 가상 머신 해킹
2. **버그바운티** - HackerOne, Bugcrowd
3. **CTF 대회** - 팀 활동
4. **OSCP 준비** - 업계 인정 자격증

---

## 주간 학습 시간 배분

```
평일 (월-금): 2시간/일 = 10시간
├── PortSwigger 랩 1-2개
├── 개념 정리
└── 도구 실습

주말: 4-6시간
├── HackTheBox 1문제
├── Writeup 분석
└── 복습
```

**총 주간 학습: 14-16시간**

---

## 체크포인트

### 3개월 후
- [ ] PortSwigger SQLi 모든 랩 완료
- [ ] PortSwigger XSS 모든 랩 완료
- [ ] Burp Suite 기본 기능 숙달
- [ ] DVWA 로컬 환경에서 전 취약점 실습

### 6개월 후
- [ ] PortSwigger 전체 랩 50% 이상 완료
- [ ] HackTheBox 10문제 이상 풀이
- [ ] 버그바운티 첫 리포트 제출

### 12개월 후
- [ ] OSCP 시험 도전
- [ ] 버그바운티 유효 취약점 발견
- [ ] 보안 직무 이직 준비 완료

---

## 다음 단계

1. [01-fundamentals.md](./01-fundamentals.md) - 기초 학습 시작
2. [04-lab-setup.md](./04-lab-setup.md) - 실습 환경 구축
