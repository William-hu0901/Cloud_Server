#!/bin/bash

echo "Starting Spring Cloud Microservices..."

# Function to start a service in background
start_service() {
    echo "Starting $1..."
    cd "$2"
    mvn spring-boot:run &
    echo "$1 started with PID $!"
    cd ..
}

# Start Eureka Server
start_service "Eureka Server" "eureka-server"
sleep 10

# Start Service Provider
start_service "Service Provider" "service-provider"
sleep 10

# Start Service Consumer
start_service "Service Consumer" "service-consumer"
sleep 10

# Start API Gateway
start_service "API Gateway" "api-gateway"

echo "All services are starting..."
echo "Eureka Server: http://localhost:8761"
echo "API Gateway: http://localhost:8080"
echo "Service Provider: http://localhost:8081"
echo "Service Consumer: http://localhost:8082"

echo "Press Ctrl+C to stop all services"

# Wait for all background processes
wait