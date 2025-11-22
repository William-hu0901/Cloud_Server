@echo off
echo Testing Spring Cloud Microservices...

echo.
echo Testing Eureka Server...
curl http://localhost:8761
if %errorlevel% neq 0 (
    echo Eureka Server is not responding!
) else (
    echo Eureka Server is running!
)

echo.
echo Testing Service Provider directly...
curl http://localhost:8081/users/1
if %errorlevel% neq 0 (
    echo Service Provider is not responding!
) else (
    echo Service Provider is running!
)

echo.
echo Testing Service Consumer directly...
curl http://localhost:8082/consumer/users/1
if %errorlevel% neq 0 (
    echo Service Consumer is not responding!
) else (
    echo Service Consumer is running!
)

echo.
echo Testing API Gateway to Service Provider...
curl http://localhost:8080/provider/users/1
if %errorlevel% neq 0 (
    echo API Gateway to Service Provider is not working!
) else (
    echo API Gateway to Service Provider is working!
)

echo.
echo Testing API Gateway to Service Consumer...
curl http://localhost:8080/consumer/users/1
if %errorlevel% neq 0 (
    echo API Gateway to Service Consumer is not working!
) else (
    echo API Gateway to Service Consumer is working!
)

echo.
echo All tests completed!
pause