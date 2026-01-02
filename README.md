# 项目名称

基于 Spring Boot 3.2.11 + Java 21 的后端服务项目

## 技术栈

### 核心框架
- **Java**: 21 (LTS)
- **Spring Boot**: 3.2.11
- **构建工具**: Maven

### 数据库
- **H2** (开发环境): 轻量级内存数据库，适合小型项目和快速开发
- **MySQL/PostgreSQL** (生产环境): 可根据需要选择

### Java 21 特性
- **虚拟线程**: 支持高并发处理（可配置启用）
- **记录模式**: 简化数据处理代码
- **字符串模板**: 更安全的字符串拼接
- **模式匹配**: 更优雅的条件判断
- **Generational ZGC**: 更低的GC延迟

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
- JDK 21+
- Maven 3.8+

### 运行项目

#### 方法1：使用启动脚本（推荐）

```bash
# 启动应用
./start.sh

# 停止应用
./stop.sh
```

**优势**：
- ✅ 自动设置Java 21环境
- ✅ 自动清理并编译
- ✅ 带彩色输出提示
- ✅ 更简洁快捷

#### 方法2：手动运行

```bash
# 1. 设置Java 21环境变量
export JAVA_HOME=/Library/Java/JavaVirtualMachines/microsoft-21.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH

# 2. 编译项目
mvn clean install

# 3. 运行项目
mvn spring-boot:run

# 停止应用
pkill -f "MxdzlkApplication"
```

### 访问地址

- **应用地址**: http://localhost:8080/api
- **API文档**: http://localhost:8080/api/swagger-ui.html
- **H2控制台**: http://localhost:8080/api/h2-console
  - JDBC URL: `jdbc:h2:mem:mxdzlk_db`
  - 用户名: `sa`
  - 密码: (空)

## 分支策略

本项目采用Git分支管理策略：

- **main**: 生产分支，用于生产环境部署
- **development**: 开发分支（默认），用于日常开发
  - 新功能开发基于此分支
  - 开发完成后合并到main分支
  - 当前默认分支

### 开发流程

```bash
# 1. 确保在development分支
git checkout development

# 2. 创建功能分支
git checkout -b feature/your-feature-name

# 3. 开发并提交
git add .
git commit -m "feat: 添加xxx功能"

# 4. 合并到development
git checkout development
git merge feature/your-feature-name

# 5. 发布时合并到main
git checkout main
git merge development
```

## 项目功能

### 已实现功能

- ✅ 用户管理CRUD
- ✅ RESTful API设计
- ✅ 参数校验
- ✅ 全局异常处理
- ✅ API文档（Swagger）
- ✅ H2内存数据库
- ✅ 数据库自动建表

### 待扩展功能

- ⬜ 用户认证与授权（Spring Security + JWT）
- ⬜ 日志管理
- ⬜ 数据库连接池优化
- ⬜ 缓存支持
- ⬜ 单元测试和集成测试
- ⬜ Docker容器化
- ⬜ 启用虚拟线程（Java 21特性，提升并发性能）

## Java 21 高级特性

### 启用虚拟线程（推荐用于生产环境）

在 `application.yml` 中添加：

```yaml
spring:
  threads:
    virtual:
      enabled: true
```

**优势**：
- 支持百万级并发请求
- 更低的内存占用
- 更高的吞吐量

**注意**：虚拟线程在Spring Boot 3.2+中完全支持，适合高并发API场景。

## API示例

### 创建用户

```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "fullName": "测试用户",
    "phone": "13800138000"
  }'
```

### 获取所有用户

```bash
curl http://localhost:8080/api/users
```

### 根据ID获取用户

```bash
curl http://localhost:8080/api/users/1
```

### 删除用户

```bash
curl -X DELETE http://localhost:8080/api/users/1
```

## 开发建议

1. **代码规范**: 遵循阿里巴巴Java开发手册
2. **注释**: 重要业务逻辑添加中文注释
3. **提交规范**: 使用约定式提交规范
   - `feat`: 新功能
   - `fix`: 修复bug
   - `docs`: 文档更新
   - `style`: 代码格式调整
   - `refactor`: 重构代码
   - `test`: 测试相关
   - `chore`: 构建/工具变动

## 许可证

Apache License 2.0
