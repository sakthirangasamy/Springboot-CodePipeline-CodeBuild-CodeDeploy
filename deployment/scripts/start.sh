#!/bin/bash

set -e

cat > /etc/systemd/system/springboot-cicd-demo.service <<'EOF'
[Unit]
Description=Spring Boot CI/CD Demo
After=network.target

[Service]
User=root
WorkingDirectory=/opt/springboot-cicd-demo
ExecStart=/usr/bin/java -jar /opt/springboot-cicd-demo/springboot-cicd-demo.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable springboot-cicd-demo
systemctl restart springboot-cicd-demo

echo "Spring Boot application started"