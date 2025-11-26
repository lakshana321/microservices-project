#!/bin/bash
# Set Java 17
export JAVA_HOME=$(/usr/libexec/java_home -v 17)

echo "========================================"
echo "Starting All Microservices"
echo "========================================"
echo ""

echo "🔧 [1/5] Starting Config Server (port 8888)..."
cd /Users/lakshanal04/Documents/microservicesproject/config-server
./mvnw spring-boot:run > /dev/null 2>&1 &
CONFIG_PID=$!
echo "    Config Server PID: $CONFIG_PID"
sleep 35

echo "📡 [2/5] Starting Discovery/Eureka (port 8761)..."
cd /Users/lakshanal04/Documents/microservicesproject/discovery
./mvnw spring-boot:run > /dev/null 2>&1 &
DISCOVERY_PID=$!
echo "    Discovery PID: $DISCOVERY_PID"
sleep 25

echo "👨‍🎓 [3/5] Starting Student Service (port 8090)..."
cd /Users/lakshanal04/Documents/microservicesproject/student
./gradlew bootRun > /dev/null 2>&1 &
STUDENT_PID=$!
echo "    Student Service PID: $STUDENT_PID"
sleep 15

echo "🏫 [4/5] Starting School Service (port 8070)..."
cd /Users/lakshanal04/Documents/microservicesproject/school
./gradlew bootRun > /dev/null 2>&1 &
SCHOOL_PID=$!
echo "    School Service PID: $SCHOOL_PID"
sleep 15

echo "🌐 [5/5] Starting Gateway (port 8222)..."
cd /Users/lakshanal04/Documents/microservicesproject/gateway
./mvnw spring-boot:run > /dev/null 2>&1 &
GATEWAY_PID=$!
echo "    Gateway PID: $GATEWAY_PID"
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
echo "To stop all services, run: ./stop-all.sh"
echo "========================================"