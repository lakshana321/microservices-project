#!/bin/bash

echo "========================================"
echo "Starting All Microservices (with logs)"
echo "========================================"
echo ""

# Create logs directory
mkdir -p logs

echo "🔧 [1/5] Starting Config Server (port 8888)..."
cd /Users/lakshanal04/Documents/microservicesproject/config-server
./mvnw spring-boot:run > ../logs/config-server.log 2>&1 &
CONFIG_PID=$!
echo "    Config Server PID: $CONFIG_PID"
echo "    Logs: logs/config-server.log"
sleep 20

echo ""
echo "📡 [2/5] Starting Discovery/Eureka (port 8761)..."
cd /Users/lakshanal04/Documents/microservicesproject/discovery
./mvnw spring-boot:run > ../logs/discovery.log 2>&1 &
DISCOVERY_PID=$!
echo "    Discovery PID: $DISCOVERY_PID"
echo "    Logs: logs/discovery.log"
sleep 20

echo ""
echo "👨‍🎓 [3/5] Starting Student Service (port 8090)..."
cd /Users/lakshanal04/Documents/microservicesproject/student
./gradlew bootRun > ../logs/student.log 2>&1 &
STUDENT_PID=$!
echo "    Student Service PID: $STUDENT_PID"
echo "    Logs: logs/student.log"
sleep 30

echo ""
echo "🏫 [4/5] Starting School Service (port 8070)..."
cd /Users/lakshanal04/Documents/microservicesproject/school
./gradlew bootRun > ../logs/school.log 2>&1 &
SCHOOL_PID=$!
echo "    School Service PID: $SCHOOL_PID"
echo "    Logs: logs/school.log"
sleep 30

echo ""
echo "🌐 [5/5] Starting Gateway (port 8222)..."
cd /Users/lakshanal04/Documents/microservicesproject/gateway
./mvnw spring-boot:run > ../logs/gateway.log 2>&1 &
GATEWAY_PID=$!
echo "    Gateway PID: $GATEWAY_PID"
echo "    Logs: logs/gateway.log"
sleep 10

echo ""
echo "========================================"
echo "✅ All services started!"
echo "========================================"
echo ""
echo "Service URLs:"
echo "  Config Server:  http://localhost:8888"
echo "  Eureka:         http://localhost:8761"
echo "  Students API:   http://localhost:8090/api/v1/students"
echo "  Schools API:    http://localhost:8070/api/v1/schools"
echo "  Gateway:        http://localhost:8222"
echo ""
echo "📋 Check logs with:"
echo "  tail -f logs/student.log"
echo "  tail -f logs/school.log"
echo "  tail -f logs/config-server.log"
echo ""
echo "🔍 Check if Config Server is serving configs:"
echo "  curl http://localhost:8888/students/default"
echo ""
echo "❌ To stop all: ./stop-all.sh"
echo "========================================"