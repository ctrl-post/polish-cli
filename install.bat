@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo === polish 安装脚本 (Windows) ===

REM 检查 Python
where python >nul 2>&1
if errorlevel 1 (
    echo 错误: 未找到 python，请先安装 Python 3
    echo 下载地址: https://www.python.org/downloads/
    echo 安装时请勾选 "Add Python to PATH"
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('python --version') do echo √ %%i

REM 安装依赖
echo 安装依赖 pyperclip...
python -m pip install pyperclip

REM 目标目录
set "TARGET_DIR=%USERPROFILE%\bin"
if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"

REM 复制文件
copy /y "%~dp0polish" "%TARGET_DIR%\polish" >nul
copy /y "%~dp0polish.bat" "%TARGET_DIR%\polish.bat" >nul

REM 添加到 PATH (用户级别)
reg query "HKCU\Environment" /v Path 2>nul | findstr /i "%TARGET_DIR%" >nul
if errorlevel 1 (
    for /f "tokens=2*" %%a in ('reg query "HKCU\Environment" /v Path 2^>nul') do set "USER_PATH=%%b"
    if defined USER_PATH (
        reg add "HKCU\Environment" /v Path /d "!USER_PATH!;%TARGET_DIR%" /f >nul
    ) else (
        reg add "HKCU\Environment" /v Path /d "%TARGET_DIR%" /f >nul
    )
    echo 已将 %TARGET_DIR% 添加到用户 PATH
    echo 请注销并重新登录，或重新打开命令行窗口
)

echo.
echo === 安装完成 ===
echo 运行 polish --config 配置 API Key 后即可使用
pause
