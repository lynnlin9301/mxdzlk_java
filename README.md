# 项目名称

基于 Spring Boot 3.2.11 + Java 17 的后端服务项目

## 技术栈

### 核心框架
- **Java**: 17
- **Spring Boot**: 3.2.11
- **构建工具**: Maven

### 数据库
- **H2** (开发环境): 轻量级内存数据库，适合小型项目和快速开发
- **MySQL/PostgreSQL** (生产环境): 可根据需要选择

### 其他技术
- **Spring Data JPA**: 数据持久化
- **Spring Validation**: 参数校验
- **Lombok**: 简化Java代码
- **SpringDoc OpenAPI**: API文档生成

## 项目结构

```
mxdzlk_java/
├── src/
│   ├── main/
│   │   ├── java/com/mxdzlk/
│   │   │   ├── MxdzlkApplication.java        # 启动类
│   │   │   ├── controller/                    # 控制器层
│   │   │   ├── service/                       # 服务层
│   │   │   ├── repository/                    # 数据访问层
│   │   │   ├── entity/                        # 实体类
│   │   │   ├── dto/                           # 数据传输对象
│   │   │   ├── config/                        # 配置类
│   │   │   └── exception/                     # 异常处理
│   │   └── resources/
│   │       ├── application.yml                # 配置文件
│   │       └── application-dev.yml            # 开发环境配置
│   └── test/                                  # 测试代码
└── pom.xml                                    # Maven配置
```

## 快速开始

### 环境要求
- JDK 17+
- Maven 3.8+
