@echo off
chcp 65001 >nul
title TopInspect - 演示服务
cd /d "%~dp0"

where conda >nul 2>nul
if errorlevel 1 (
    echo [错误] 未找到 conda。请在“Anaconda Prompt”中运行，
    echo 或先执行 INSTALL_ENV.bat 安装环境。
    pause
    exit /b 1
)

call conda activate TopInspect
if errorlevel 1 (
    echo [错误] 无法激活 TopInspect 环境，请先运行 INSTALL_ENV.bat。
    pause
    exit /b 1
)

if not exist "frontend\dist\index.html" (
    echo [错误] 缺少 frontend\dist\index.html，网页文件不完整。
    pause
    exit /b 1
)

if not exist "data\NF-UNSW-NB15-v3-test-split.csv" (
    echo [错误] 缺少完整测试集。
    pause
    exit /b 1
)

if not exist "checkpoints\GraphIDS_NF-UNSW-NB15-v3_original.ckpt" (
    echo [错误] 缺少 GraphIDS 原版模型权重。
    pause
    exit /b 1
)

echo ============================================================
echo TopInspect 正在启动
echo 浏览器地址：http://127.0.0.1:8000
echo 若浏览器打开过早，请等待几秒后刷新页面。
echo 演示结束后，在本窗口按 Ctrl+C 停止服务。
echo ============================================================
echo.

start "" "http://127.0.0.1:8000"
python -m uvicorn server.api:app --host 127.0.0.1 --port 8000

echo.
echo TopInspect 服务已停止。
pause
