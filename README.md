# Cloud Server

这是一个使用Spring Cloud构建的微服务项目，包含了Spring Cloud的基本功能组件。

## 项目结构

本项目包含以下模块：

- **eureka-server**: 服务注册中心，端口8761
- **service-provider**: 服务提供者，端口8081
- **service-consumer**: 服务消费者，端口8082
- **api-gateway**: API网关，端口8080

## 技术栈

- Spring Boot 2.7.14
- Spring Cloud 2021.0.8
- Eureka Server/Client (服务注册与发现)
- OpenFeign (声明式服务调用)
- Spring Cloud Gateway (API网关)
- Java 11

## 启动步骤

### 前提条件

- JDK 11或更高版本
- Maven 3.6或更高版本

### 启动顺序

1. **编译项目**
   ```bash
   mvn clean install
   ```

2. **启动Eureka服务注册中心**
   ```bash
   cd eureka-server
   mvn spring-boot:run
   ```
   访问 http://localhost:8761 查看Eureka控制台

3. **启动服务提供者**
   ```bash
   cd service-provider
   mvn spring-boot:run
   ```
   服务将在端口8081启动，并自动注册到Eureka

4. **启动服务消费者**
   ```bash
   cd service-consumer
   mvn spring-boot:run
   ```
   服务将在端口8082启动，并自动注册到Eureka

5. **启动API网关**
   ```bash
   cd api-gateway
   mvn spring-boot:run
   ```
   网关将在端口8080启动，并自动注册到Eureka

## 测试应用

### 直接访问服务

1. **服务提供者API**
   - 获取所有用户: http://localhost:8081/users/
   - 获取特定用户: http://localhost:8081/users/1

2. **服务消费者API**
   - 获取所有用户: http://localhost:8082/consumer/users/
   - 获取特定用户: http://localhost:8082/consumer/users/1

### 通过API网关访问

1. **通过网关访问服务提供者**
   - 获取所有用户: http://localhost:8080/provider/users/
   - 获取特定用户: http://localhost:8080/provider/users/1

2. **通过网关访问服务消费者**
   - 获取所有用户: http://localhost:8080/consumer/users/
   - 获取特定用户: http://localhost:8080/consumer/users/1

## 运行测试

### 运行所有测试
```bash
mvn test
```

### 运行特定模块的测试
```bash
# Eureka Server测试
cd eureka-server && mvn test

# Service Provider测试
cd service-provider && mvn test

# Service Consumer测试
cd service-consumer && mvn test

# API Gateway测试
cd api-gateway && mvn test
```

## 项目特性

1. **服务注册与发现**: 使用Eureka作为服务注册中心
2. **负载均衡**: 通过Ribbon实现客户端负载均衡
3. **声明式服务调用**: 使用OpenFeign简化服务间调用
4. **API网关**: 使用Spring Cloud Gateway统一入口
5. **健康检查**: 集成Spring Boot Actuator提供健康检查端点

## 扩展建议

1. 添加配置中心(Config Server)实现配置统一管理
2. 添加断路器(Hystrix/Sentinel)实现服务熔断
3. 添加链路追踪(Sleuth/Zipkin)实现分布式追踪
4. 添加安全认证(Spring Security/OAuth2)实现服务安全
5. 添加分布式事务(Seata)保证数据一致性
