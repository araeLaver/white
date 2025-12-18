#!/bin/bash
# 자동화 정보수집 스크립트
# 사용법: ./recon.sh target.com

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "Usage: ./recon.sh <target.com>"
    exit 1
fi

OUTDIR="recon_$TARGET"
mkdir -p $OUTDIR

echo "=========================================="
echo "[*] Target: $TARGET"
echo "[*] Output: $OUTDIR/"
echo "=========================================="

# 1. 서브도메인 수집
echo ""
echo "[1/6] Subdomain enumeration..."
subfinder -d $TARGET -silent -o $OUTDIR/subdomains.txt 2>/dev/null
echo "    Found: $(wc -l < $OUTDIR/subdomains.txt) subdomains"

# 2. 살아있는 호스트 확인
echo ""
echo "[2/6] Checking alive hosts..."
cat $OUTDIR/subdomains.txt | httpx -silent -o $OUTDIR/alive.txt 2>/dev/null
echo "    Alive: $(wc -l < $OUTDIR/alive.txt) hosts"

# 3. 포트 스캔
echo ""
echo "[3/6] Port scanning (top 1000)..."
nmap -iL $OUTDIR/alive.txt -top-ports 1000 --min-rate=1000 -oN $OUTDIR/ports.txt 2>/dev/null
echo "    Done: $OUTDIR/ports.txt"

# 4. 디렉토리 브루트포스
echo ""
echo "[4/6] Directory bruteforce..."
for url in $(cat $OUTDIR/alive.txt | head -10); do
    domain=$(echo $url | sed 's/https\?:\/\///' | sed 's/\///')
    ffuf -u $url/FUZZ -w /usr/share/seclists/Discovery/Web-Content/common.txt \
         -mc 200,301,302,403 -o $OUTDIR/dirs_$domain.json -s 2>/dev/null
done
echo "    Done"

# 5. 기술 스택 파악
echo ""
echo "[5/6] Technology detection..."
for url in $(cat $OUTDIR/alive.txt | head -10); do
    whatweb $url --quiet >> $OUTDIR/tech.txt 2>/dev/null
done
echo "    Done: $OUTDIR/tech.txt"

# 6. 취약점 스캔
echo ""
echo "[6/6] Vulnerability scan (nuclei)..."
nuclei -l $OUTDIR/alive.txt -t cves/ -t exposures/ -s critical,high \
       -o $OUTDIR/vulns.txt -silent 2>/dev/null
echo "    Done: $OUTDIR/vulns.txt"

echo ""
echo "=========================================="
echo "[*] Recon complete!"
echo "[*] Results in: $OUTDIR/"
echo "=========================================="
ls -la $OUTDIR/
