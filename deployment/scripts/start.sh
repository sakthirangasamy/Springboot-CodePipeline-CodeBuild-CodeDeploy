#!/bin/bash
set -e

echo "Setting permissions"

chown springboot:springboot /opt/springboot/app.jar
chmod 500 /opt/springboot/app.jar

cat > /etc/systemd/system/springboot.service <<'EOF'
[Unit]
Description=Spring Boot Application
After=network.target

[Service]
User=springboot
WorkingDirectory=/opt/springboot
EnvironmentFile=/etc/springboot.env
ExecStart=/usr/bin/java -jar /opt/springboot/app.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable springboot
systemctl restart springboot

echo "Spring Boot application started"