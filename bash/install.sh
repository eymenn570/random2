
#!/bin/bash

clear

echo "=============================="
echo "       WHOIS REPORT"
echo "=============================="
echo
echo "1) PTR Sorgula"
echo "2) DNS Google"
echo "3) DNS AdGuard"
echo "4) URL Listesi"
echo "5) Çıkış"
echo

read -r -p "Secim: " secim

case "$secim" in

1)
    echo
    read -r -p "Reverse DNS adresi: " adres

    echo
    echo "PTR Sorgusu yapiliyor..."
    echo

    curl -sG "https://dns.google/resolve" \
        --data-urlencode "name=$adres" \
        --data-urlencode "type=PTR"

    echo
    ;;

2)
    curl -sG "https://dns.google/resolve" \
        --data-urlencode "name=dns.google" \
        --data-urlencode "type=A"
    echo
    ;;

3)
    curl -sG "https://dns.google/resolve" \
        --data-urlencode "name=dns.adguard.com" \
        --data-urlencode "type=A"
    echo
    ;;

4)
    if [ -f url_list.txt ]; then
        cat url_list.txt
    else
        echo "url_list.txt bulunamadi!"
    fi
    ;;

5)
    echo "Cikis yapiliyor..."
    exit 0
    ;;

dns dns.google)
curl https://dns.google/resolve?name=8.8.8.8.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.6.8.4.0.6.8.4.1.0.0.2.ip6.arpa&type=PTR
;;

*)
    echo "Gecersiz secim!"
    ;;

esac
