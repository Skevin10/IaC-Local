#!/bin/bash
set -euxo pipefail

mkdir -p /opt/api

cat > /opt/api/api.py <<'APIEOF'
import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        ok = self.path == "/health"
        body = {"status": "ok"} if ok else {"error": "not found"}
        data = json.dumps(body, separators=(",", ":")).encode()
        self.send_response(200 if ok else 404)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)


ThreadingHTTPServer(("0.0.0.0", int(os.environ["PORT"])), Handler).serve_forever()
APIEOF

chmod 755 /opt/api
chmod 644 /opt/api/api.py

cat > /etc/systemd/system/api.service <<'UNIT'
[Unit]
Description=API de prueba
After=network-online.target
Wants=network-online.target

[Service]
Environment=PORT=${app_port}
ExecStart=/usr/bin/python3 /opt/api/api.py
DynamicUser=yes
Restart=always

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable --now api
