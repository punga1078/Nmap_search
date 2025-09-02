#!/bin/bash
# Script de perfiles Nmap - by Facu & ChatGPT

target=$1

if [ -z "$target" ]; then
    echo "Uso: $0 <IP>"
    exit 1
fi

echo "=== Perfiles de Nmap ==="
echo "1) Escaneo rápido (todos los puertos)"
echo "2) Escaneo completo/agresivo"
echo "3) Escaneo evasivo/lento"
echo "4) Escaneo sigiloso (fragmentado)"
echo "5) DNS sigiloso (dns-nsid)"
echo "6) HTTP versión (headers)"
echo "7) Custom (-sV enfocado en puerto)"
echo "8) Firewall Evasion: Data length"
echo "9) Firewall Evasion: Source port 53"
echo "10) Firewall Evasion: Spoofed MAC"
echo "========================"
read -p "Elegí opción: " opt

case $opt in
    1)
        echo "[+] Escaneo rápido..."
        nmap -p- -T4 -n -v $target
        ;;
    2)
        echo "[+] Escaneo completo/agresivo..."
        nmap -A -p- -T4 $target
        ;;
    3)
        echo "[+] Escaneo evasivo/lento..."
        nmap -p- -T2 -n --scan-delay 1s --max-retries 3 $target
        ;;
    4)
        echo "[+] Escaneo sigiloso fragmentado..."
        nmap -sS -p- -T2 -f --mtu 16 $target
        ;;
    5)
        echo "[+] Escaneo DNS sigiloso..."
        nmap -sU -p 53 --script dns-nsid --scan-delay 1s -T2 $target
        ;;
    6)
        echo "[+] Escaneo HTTP para headers..."
        nmap -sV -p 80,443 --script http-server-header $target
        ;;
    7)
        read -p "Puerto objetivo: " port
        echo "[+] Escaneo de versión en puerto $port..."
        nmap -sS -sV -T2 --scan-delay 1s -p $port $target
        ;;
    8)
        echo "[+] Evasión con data length (relleno aleatorio)..."
        nmap -sS -sV -p- --data-length 25 -T2 $target
        ;;
    9)
        echo "[+] Evasión usando puerto de origen 53..."
        nmap -sS -sV -p- --source-port 53 -T2 $target
        ;;
    10)
        echo "[+] Evasión con MAC spoofing (Cisco)..."
        nmap -sS -sV -p- --spoof-mac Cisco -T2 $target
        ;;
    *)
        echo "Opción inválida."
        ;;
esac
