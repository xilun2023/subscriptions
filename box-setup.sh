#!/bin/bash
cd ~/node || mkdir -p ~/node && cd ~/node
printf '%s' '{"inbounds":[{"port":8080,"protocol":"vless","settings":{"clients":[{"id":"810d4d3b-2784-4013-b67e-eae39485ac93"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/ws"}}}],"outbounds":[{"protocol":"freedom"}]}' > config.json
nohup ./xray run -c config.json > xray.log 2>&1 &
curl -L -o cloudflared https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64
chmod +x cloudflared
nohup ./cloudflared tunnel --url http://localhost:8080 > cf.log 2>&1 &
sleep 10
grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' cf.log | head -1
