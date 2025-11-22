#!/bin/bash

echo "Testing Spring Cloud Microservices..."

echo ""
echo "Testing Eureka Server..."
if curl -s http://localhost:8761 > /dev/null; then
    echo "Eureka Server is running!"
else
    echo "Eureka Server is not responding!"
fi

echo ""
echo "Testing Service Provider directly..."
if curl -s http://localhost:8081/users/1 > /dev/null; then
    echo "Service Provider is running!"
else
    echo "Service Provider is not responding!"
fi

echo ""
echo "Testing Service Consumer directly..."
if curl -s http://localhost:8082/consumer/users/1 > /dev/null; then
    echo "Service Consumer is running!"
else
    echo "Service Consumer is not responding!"
fi

echo ""
echo "Testing API Gateway to Service Provider..."
if curl -s http://localhost:8080/provider/users/1 > /dev/null; then
    echo "API Gateway to Service Provider is working!"
else
    echo "API Gateway to Service Provider is not working!"
fi

echo ""
echo "Testing API Gateway to Service Consumer..."
if curl -s http://localhost:8080/consumer/users/1 > /dev/null; then
    echo "API Gateway to Service Consumer is working!"
else
    echo "API Gateway to Service Consumer is not working!"
fi

echo ""
echo "All tests completed!"