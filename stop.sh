#!/bin/bash

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Spring Boot 应用停止脚本${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 查找Java进程
PID=$(ps aux | grep -E "[M]xdzlkApplication" | awk '{print $2}')

if [ -n "$PID" ]; then
    echo -e "${GREEN}找到应用进程 (PID: $PID)${NC}"
    echo -e "${RED}正在停止应用...${NC}"
    kill $PID
    sleep 2
    
    # 验证是否已停止
    if ps -p $PID > /dev/null; then
        echo -e "${RED}强制停止应用...${NC}"
        kill -9 $PID
    fi
    
    echo -e "${GREEN}✅ 应用已成功停止${NC}"
else
    echo -e "${BLUE}未找到运行中的应用${NC}"
fi

echo ""