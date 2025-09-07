#!/bin/bash
# Banner
clear
echo "=============================================="
echo "        TOOLS INI DIBUuat OLEH CYBER FLAY      "
echo "=============================================="
echo "[1] OSINT Tools"
echo "[2] Deface Simulation"
echo "[3] Menu Lain (Utilities)"
echo "[0] Keluar"
read -p "Pilih menu: " menu
if [[ $menu == "1" ]]; then
    echo "--- OSINT MENU ---"
    echo "[1] WHOIS Lookup"
    echo "[2] GeoIP Lookup"
    echo "[3] Extract Links Website"
    echo "[4] HTTP Headers Check"
    echo "[5] SSL Certificate Info"
    echo "[6] Security Headers Scan"
    echo "[7] ThreatFox IOC Lookup"
    echo "[8] DNS Lookup"
    echo "[9] Reverse DNS Lookup"
    echo "[10] Subdomain Finder"
    echo "[11] Email Breach Check"
    echo "[12] IP Port Scan"
    echo "[13] ASN Lookup"
    echo "[14] Crawl Website"
    echo "[15] Username Check (50 sites)"
    read -p "Pilih OSINT: " osint
    case $osint in
        1) read -p "Domain: " d; whois $d ;;
        2) read -p "IP: " ip; curl -s ipinfo.io/$ip ;;
        3) read -p "Website: " w; curl -s $w | grep -o 'http[^"]*' ;;
        4) read -p "Website: " w; curl -I $w ;;
        5) read -p "Domain: " d; echo | openssl s_client -connect $d:443 2>/dev/null | openssl x509 -noout -dates -issuer -subject ;;
        6) read -p "Website: " w; curl -I $w | grep -i "strict\|x-frame\|xss" ;;
        7) read -p "Query (IP/Domain): " q; curl -s "https://threatfox-api.abuse.ch/api/v1/" -d '{"query":"search_ioc","search_term":"'$q'"}' ;;
        8) read -p "Domain: " d; nslookup $d ;;
        9) read -p "IP: " ip; dig -x $ip +short ;;
        10) read -p "Domain: " d; curl -s "https://crt.sh/?q=%25.$d&output=json" | jq '.[].name_value' ;;
        11) read -p "Email: " e; curl -s "https://haveibeenpwned.com/unifiedsearch/$e" ;;
        12) read -p "Target: " t; nmap -F $t ;;
        13) read -p "IP: " ip; whois $ip | grep -i asn ;;
        14) read -p "Website: " w; wget -r --spider $w ;;
        15) read -p "Username: " u; for site in facebook.com instagram.com twitter.com github.com reddit.com tiktok.com; do echo "Cek $site ..."; curl -s -L https://$site/$u | grep -q "$u" && echo "[+] Ada di $site" || echo "[-] Tidak ada di $site"; done ;;
    esac
elif [[ $menu == "2" ]]; then
    echo "--- DEFACE SIMULATION ---"
    read -p "Nama file deface (contoh: deface.html): " f
    read -p "Pesan deface (HTML allowed): " m
    echo "<html><body><h1>$m</h1></body></html>" > $f
    echo "File deface tersimpan: $f"
elif [[ $menu == "3" ]]; then
    echo "--- MENU LAIN (UTILITIES) ---"
    echo "[1] Cek Cuaca"
    echo "[2] Kalkulator"
    echo "[3] Generator Password"
    echo "[4] Random Quote"
    echo "[5] Random Joke"
    echo "[6] Translate (EN<->ID)"
    echo "[7] Chat AI"
    echo "[8] Nama Hacker Style"
    echo "[9] Kalender"
    echo "[10] Stopwatch/Timer"
    read -p "Pilih: " util
    case $util in
        1) read -p "Kota: " k; curl -s wttr.in/$k?format=3 ;;
        2) read -p "Hitung: " h; echo "$h" | bc ;;
        3) openssl rand -base64 12 ;;
        4) curl -s https://api.quotable.io/random | jq -r '.content' ;;
        5) curl -s https://icanhazdadjoke.com/ -H "Accept: application/json" | jq -r '.joke' ;;
        6) read -p "Text: " t; curl -s -X POST -H "Content-Type: application/json" -d '{"q":"'$t'","source":"auto","target":"en"}' https://libretranslate.de/translate | jq -r '.translatedText' ;;
        7) read -p "Tanya AI: " q; curl -s "https://duckduckgo.com/?q=$q&format=json" | jq '.' ;;
        8) read -p "Nama: " n; figlet $n ;;
        9) cal ;;
        10) read -p "Detik: " s; for i in $(seq $s -1 1); do echo -ne "$i "; sleep 1; done; echo "Waktu habis!" ;;
    esac
else
    echo "Keluar..."
fi
