#!/bin/bash
# EC2 user-data: deploys chandu-tic-tac-toe on Ubuntu and serves it on port 8080.
set -euxo pipefail

REPO_URL=https://github.com/GandlaChandu/chandu-tic-tac-toe.git
APP_DIR=/opt/chandu-tic-tac-toe
PORT=8080

apt-get update -y
apt-get install -y git python3

rm -rf "$APP_DIR"
git clone --depth 1 "$REPO_URL" "$APP_DIR"
chown -R ubuntu:ubuntu "$APP_DIR"

cat > /etc/systemd/system/chandu-tic-tac-toe.service <<UNIT
[Unit]
Description=Chandu Tic-Tac-Toe static server
After=network-online.target
Wants=network-online.target

[Service]
User=ubuntu
WorkingDirectory=$APP_DIR
ExecStart=/usr/bin/python3 -m http.server $PORT
Restart=always

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable chandu-tic-tac-toe.service
systemctl restart chandu-tic-tac-toe.service
