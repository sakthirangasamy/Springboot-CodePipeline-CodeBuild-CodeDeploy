#!/bin/bash
set -e

echo "Preparing Spring Boot deployment directory"

if ! id springboot >/dev/null 2>&1; then
    useradd --system --no-create-home --shell /usr/sbin/nologin springboot
fi

mkdir -p /opt/springboot
chown springboot:springboot /opt/springboot

echo "Installation preparation completed"