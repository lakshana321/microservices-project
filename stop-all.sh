#!/bin/bash

echo "========================================"
echo "Stopping All Microservices"
echo "========================================"
echo ""

# Stop Maven processes (Config Server, Discovery, Gateway)
echo "Stopping Maven processes..."
pkill -f "spring-boot-maven-plugin"

# Stop Gradle processes (Student, School)
echo "Stopping Gradle processes..."
pkill -f "gradle"
pkill -f "GradleDaemon"

# Additional cleanup
pkill -f "config-server"
pkill -f "discovery"
pkill -f "student"
pkill -f "school"
pkill -f "gateway"

sleep 3

echo ""
echo "✅ All services stopped!"
echo "========================================"