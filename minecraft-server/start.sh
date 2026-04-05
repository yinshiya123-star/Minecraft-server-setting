#!/bin/bash
# ==============================================
# Minecraft 生存服务器 - 启动脚本
# ==============================================
# 使用方法: ./start.sh
# 需要先安装 Docker 和 Docker Compose
# ==============================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Eason's Minecraft 服务器启动脚本${NC}"
echo -e "${GREEN}========================================${NC}"

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}错误: Docker 未运行，请先启动 Docker${NC}"
    exit 1
fi

# 检查 docker-compose 是否可用
if ! command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker compose"
else
    COMPOSE_CMD="docker-compose"
fi

echo -e "${YELLOW}正在启动 Minecraft 服务器...${NC}"
echo -e "${YELLOW}首次启动需要下载服务端，约 5-10 分钟${NC}"
echo -e "${YELLOW}BlueMap 地图渲染需要进游戏后等待几分钟${NC}"

# 启动服务
${COMPOSE_CMD} up -d

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  服务器启动中...${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "服务器状态: ${COMPOSE_CMD} ps"
echo -e "查看日志:   ${COMPOSE_CMD} logs -f"
echo -e "停止服务器: ${COMPOSE_CMD} down"
echo ""
echo -e "${YELLOW}注意事项:${NC}"
echo -e "1. 首次运行需要等服务端下载完成 (看日志)"
echo -e "2. 进游戏后等待 BlueMap 渲染地图"
echo -e "3. 地图访问: http://你的域名:8100 或 http://服务器IP:8100"
echo -e "4. 语音 mod: 进入游戏后按 V 键打开语音设置"
