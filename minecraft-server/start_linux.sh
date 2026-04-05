#!/bin/bash
# ==============================================
# Minecraft 生存服务器 - 启动脚本
# 适用于 Linux
# ==============================================
#
# 使用方法:
#   1. 打开终端
#   2. 进入目录: cd ~/minecraft-server
#   3. 运行: ./start_linux.sh
#
# ==============================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Eason's Minecraft 服务器${NC}"
echo -e "${BLUE}  适用于 Linux${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}错误: Docker 未运行${NC}"
    echo ""
    echo "请先启动 Docker:"
    echo "  Ubuntu/Debian: sudo systemctl start docker"
    echo "  Fedora:        sudo systemctl start dockerd"
    echo "  Arch:          sudo systemctl start docker"
    echo ""
    echo "或者设置开机自启:"
    echo "  sudo systemctl enable docker"
    echo ""
    read -p "按 Enter 退出..."
    exit 1
fi
echo -e "${GREEN}[OK]${NC} Docker 已运行"

echo ""
echo -e "${YELLOW}[1/2]${NC} 启动服务器容器..."
echo -e "${YELLOW}首次启动需要下载服务端，约 5-15 分钟${NC}"
echo ""

docker compose up -d --build

echo ""
echo -e "${GREEN}[2/2]${NC} 启动完成！"
echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "  查看日志:   docker compose logs -f"
echo -e "  停止服务器: docker compose down"
echo -e "  重启服务器: docker compose restart"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "启动后等待约 2 分钟，再用 Minecraft 连接！"
echo ""
read -p "按 Enter 退出..."
