#!/bin/bash

echo "Stopping Spring Boot application"

systemctl stop springboot || true

echo "Application stopped"