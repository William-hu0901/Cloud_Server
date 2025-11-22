@echo off
echo Starting Spring Cloud Microservices...

echo Starting Eureka Server...
start "Eureka Server" cmd /k "cd eureka-server && mvn spring-boot:run"

timeout /t 10

echo Starting Service Provider...
start "Service Provider" cmd /k "cd service-provider && mvn spring-boot:run"

timeout /t 10

echo Starting Service Consumer...
start "Service Consumer" cmd /k "cd service-consumer && mvn spring-boot:run"

timeout /t 10

echo Starting API Gateway...
start "API Gateway" cmd /k "cd api-gateway && mvn spring-boot:run"

echo All services are starting...
echo Eureka Server: http://localhost:8761
echo API Gateway: http://localhost:8080
echo Service Provider: http://localhost:8081
echo Service Consumer: http://localhost:8082

pause