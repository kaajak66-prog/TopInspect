@echo off
chcp 65001 >nul
title TopInspect - 首次安装环境
cd /d "%~dp0"

echo ============================================================
echo TopInspect 首次环境安装
echo 需要已安装 Anaconda 或 Miniconda，并保持网络连接。
echo 本脚本默认安装兼容性较好的 CPU 版本。
echo ============================================================
echo.

where conda >nul 2>nul
if errorlevel 1 (
    echo [错误] 未找到 conda。请先安装 Anaconda 或 Miniconda，
    echo 然后在“Anaconda Prompt”中运行本脚本。
    pause
    exit /b 1
)

call conda env list | findstr /R /C:"^TopInspect " >nul
if errorlevel 1 (
    call conda create -n TopInspect python=3.11 -y
    if errorlevel 1 goto :failed
) else (
    echo [提示] 已存在 TopInspect 环境，将检查并补齐依赖。
)

call conda activate TopInspect
if errorlevel 1 goto :failed

python -m pip install --upgrade pip
if errorlevel 1 goto :failed

python -m pip install torch==2.5.1 torchvision==0.20.1 torchaudio==2.5.1 --index-url https://download.pytorch.org/whl/cpu
if errorlevel 1 goto :failed

python -m pip install torch-geometric==2.7.0
if errorlevel 1 goto :failed

python -m pip install pyg_lib torch-scatter torch-sparse -f https://data.pyg.org/whl/torch-2.5.1+cpu.html
if errorlevel 1 goto :failed

python -m pip install pandas==3.1.0 scipy==1.17.1 scikit-learn==1.7.2 pyod==3.6.7 fastapi==0.162.0 uvicorn python-multipart sse-starlette httpx python-dotenv PyYAML pytest wandb tqdm
if errorlevel 1 goto :failed

python -m pip check
if errorlevel 1 goto :failed

echo.
echo ============================================================
echo [完成] TopInspect 环境安装成功。
echo 以后演示只需双击 START_DEMO.bat。
echo ============================================================
pause
exit /b 0

:failed
echo.
echo [失败] 安装过程中出现错误。请保留本窗口中的错误信息。
pause
exit /b 1
