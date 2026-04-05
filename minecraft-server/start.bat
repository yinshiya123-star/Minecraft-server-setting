@echo off
chcp 65001 >nul
title Minecraft 服务器
cd /d "%~dp0"

echo ========================================
echo   Eason's Minecraft 服务器
echo   适用于 Windows
echo ========================================
echo.

echo [1/4] 检查 Docker...
docker info >nul 2>&1
if errorlevel 1 (
    echo.
    echo [错误] Docker 未运行！
    echo 请先启动 Docker Desktop，然后重新运行此脚本
    echo.
    pause
    exit /b 1
)
echo [OK] Docker 已运行

echo.
echo [2/4] 启动 MySQL...（跳过，没有MySQL）
echo [3/4] 启动服务器容器...
echo 首次启动需要下载服务端，请耐心等待 5-15 分钟
echo.

docker compose up -d --build

echo.
echo [4/4] 启动完成！
echo.
echo ========================================
echo   查看日志:   docker compose logs -f
echo   停止服务器: docker compose down
echo   重启服务器: docker compose restart
echo ========================================
echo.
echo 启动后等待约 2 分钟，然后用 Minecraft 连接！
echo.
pause
