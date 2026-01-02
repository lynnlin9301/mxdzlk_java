#!/bin/bash

# 设置Java 21环境
export JAVA_HOME=/Library/Java/JavaVirtualMachines/microsoft-21.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Spring Boot 应用启动脚本${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${GREEN}Java 版本:${NC}"
java -version
echo ""
echo -e "${GREEN}正在编译并启动应用...${NC}"
echo ""

# 清理并编译
mvn clean compile

# 启动应用
mvn spring-boot:run