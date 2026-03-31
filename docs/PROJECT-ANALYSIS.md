# 프로젝트 분석 보고서

> 생성일: 2026-03-31

---

## 1. 프로젝트 개요

**목적:** 백엔드 개발자(8년차)가 화이트해커(보안 전문가)로 전향하기 위한 체계적 학습 자료 저장소

**대상:** 이미 HTTP, API, 서버 구조 등 백엔드 지식을 갖춘 개발자

---

## 2. 저장소 구조

```
white/
├── docs/                          # 학습 문서 (8개 파일)
│   ├── 00-roadmap.md              # 전체 로드맵 (12개월 계획)
│   ├── 01-fundamentals.md         # Phase 1: 네트워크/리눅스/웹 기초
│   ├── 02-web-hacking.md          # Phase 2: OWASP Top 10 취약점
│   ├── 03-tools.md                # Phase 3: 보안 도구 사용법
│   ├── 04-lab-setup.md            # 실습 환경 구축 가이드
│   ├── 05-practical-skills.md     # 실무 스킬 정리
│   ├── 06-real-world-skills.md    # 실전 모의해킹/버그바운티 기법
│   └── 07-complete-skill-map.md   # 전체 스킬맵 (12개 분야)
├── labs/                          # 실습 코드 및 환경
│   ├── docker-compose.yml         # DVWA, Juice Shop, WebGoat
│   ├── recon.sh                   # 자동화 정보수집 스크립트
│   └── payloads.txt               # 페이로드 모음 (SQLi, XSS, SSRF 등)
└── .gitignore
```

---

## 3. 콘텐츠 분석

### 3.1 학습 로드맵 (00-roadmap.md)

| Phase | 기간 | 내용 |
|-------|------|------|
| Phase 1 | 1-2개월 | 네트워크, 리눅스, 웹 기초 |
| Phase 2 | 3-4개월 | OWASP Top 10 웹 취약점 실습 |
| Phase 3 | 병행 | 보안 도구 숙달 |
| Phase 4 | 6개월~ | HackTheBox, 버그바운티, OSCP |

**학습 시간:** 주 14-16시간 (평일 2시간 + 주말 4-6시간)

### 3.2 문서별 내용 요약

| 문서 | 분량 | 핵심 주제 |
|------|------|-----------|
| 01-fundamentals | ~240줄 | OSI 7계층, TCP/IP, 리눅스 권한, HTTP 심화, 인증/인가 |
| 02-web-hacking | ~383줄 | SQLi, XSS, CSRF, SSRF, IDOR, Auth 취약점, XXE |
| 03-tools | ~467줄 | Burp Suite, Nmap, ffuf/Gobuster, SQLMap, Nikto, Hydra |
| 04-lab-setup | ~418줄 | Docker 환경, Kali Linux VM, 네트워크 격리 구성 |
| 05-practical-skills | ~355줄 | 정보수집, 웹 공격, 코드 분석, 보고서 작성 |
| 06-real-world-skills | ~589줄 | 실전 페이로드, 필터 우회, 버그바운티 리포트 |
| 07-complete-skill-map | ~500줄+ | 12개 분야 종합 (웹/네트워크/시스템/클라우드/모바일 등) |

### 3.3 실습 환경

**Docker 기반 취약 웹앱 3종:**
- DVWA (port 80) - 입문용, 10가지 취약점
- OWASP Juice Shop (port 3000) - 100+ 챌린지
- WebGoat (port 8081) - 가이드 포함 학습

**자동화 도구:**
- `recon.sh` - Subfinder, httpx, Nmap, ffuf, WhatWeb, Nuclei 통합 파이프라인
- `payloads.txt` - SQLi, XSS, SSRF, Path Traversal, Command Injection, SSTI, XXE, Auth Bypass 페이로드 (~247줄)

---

## 4. 다루는 기술 분야

### 공격 기법 (10개 카테고리)

1. **Injection**: SQL, NoSQL, Command, LDAP, XPath, Header
2. **XSS**: Reflected, Stored, DOM-based + 필터 우회
3. **CSRF/SSRF**: 토큰 우회, 클라우드 메타데이터 탈취
4. **인증/인가**: 브루트포스, 세션 공격, JWT 조작, 2FA 우회, IDOR
5. **파일 관련**: 업로드 웹쉘, Path Traversal, LFI/RFI
6. **XXE/역직렬화**: XML External Entity, Insecure Deserialization
7. **SSTI**: Jinja2, Twig 템플릿 인젝션
8. **네트워크**: 포트 스캔, ARP Spoofing, MITM
9. **시스템**: 권한 상승 (Linux SUID, sudo, cron)
10. **암호학**: 해시 크래킹, JWT 공격

### 도구 스택 (15개)

| 카테고리 | 도구 |
|---------|------|
| 웹 프록시 | Burp Suite |
| 네트워크 스캔 | Nmap |
| 디렉토리 스캔 | ffuf, Gobuster, Feroxbuster |
| SQLi 자동화 | SQLMap |
| 서브도메인 | Subfinder, Amass |
| 호스트 확인 | httpx |
| 취약점 스캔 | Nuclei, Nikto |
| 브루트포스 | Hydra |
| 패스워드 크랙 | Hashcat, John the Ripper |
| 패킷 분석 | Wireshark |
| 기술 탐지 | WhatWeb, Wappalyzer |

### 학습 플랫폼 (4개)

- PortSwigger Web Security Academy (핵심)
- HackTheBox
- TryHackMe
- OverTheWire Bandit

---

## 5. 강점 및 특징

1. **체계적 구조** - Phase별 단계적 학습 경로가 명확
2. **실용적 관점** - 백엔드 개발자의 기존 지식과 연결하여 설명
3. **실습 중심** - Docker 환경, 자동화 스크립트, 페이로드 모음 제공
4. **체크리스트** - 각 문서에 진행 상황 추적 가능한 체크리스트 포함
5. **방어 기법 포함** - 공격뿐 아니라 안전한 코드 예시도 함께 제공
6. **커리어 목표 명확** - 3/6/12개월 마일스톤 설정 (OSCP, 버그바운티)

---

## 6. 개선 가능 영역

| 영역 | 현재 상태 | 제안 |
|------|----------|------|
| API 보안 | 간략히 언급 | REST/GraphQL API 취약점 전용 문서 추가 |
| 클라우드 보안 | 07에서 개요만 | AWS/GCP/Azure 실습 시나리오 |
| 자동화 | recon.sh 1개 | 취약점별 자동화 스크립트 확장 |
| CTF 풀이 | 미포함 | Writeup 정리 폴더 추가 |
| 진행 추적 | 마크다운 체크리스트 | 학습 진행률 대시보드 또는 스크립트 |
| 한국 특화 | 없음 | 국내 보안 자격증(KISA), 법률, 커뮤니티 정보 |

---

## 7. 요약

이 프로젝트는 **백엔드 개발자의 화이트해커 전향**을 위한 종합 학습 저장소입니다. 기초(네트워크/리눅스)부터 실전(버그바운티/OSCP)까지 12개월 로드맵을 제공하며, 8개의 학습 문서와 3개의 실습 파일로 구성되어 있습니다. OWASP Top 10 중심의 웹 해킹에 가장 많은 비중을 두고 있으며, Docker 기반 실습 환경과 자동화 스크립트가 포함되어 즉시 실습을 시작할 수 있습니다.
