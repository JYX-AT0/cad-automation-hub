@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
set "TARGET_DIR=%~dp0..\02_MCP服务端_MCP_Servers\Autocad-MCP-Pro"
cd /d "%TARGET_DIR%"
if not exist "server.py" (
    echo [ERROR] 没找到 server.py: %TARGET_DIR%
    echo         请保持本脚本位于 "03_配置模板与快速部署_Setup_And_Configs" 目录中。
    pause
    exit /b 1
)
echo ==========================================================
echo   AutoCAD MCP Pro 独立环境部署脚本
echo ==========================================================
echo.

set "PY_CMD="
py -3.12 --version >nul 2>nul && set "PY_CMD=py -3.12"
if not defined PY_CMD (py -3.11 --version >nul 2>nul && set "PY_CMD=py -3.11")
if not defined PY_CMD (where python >nul 2>nul && set "PY_CMD=python")
if not defined PY_CMD (
    echo [错误] 未检测到 Python 3.11+，请先安装 Python 3.11 或 3.12。
    pause
    exit /b 1
)
echo [1/4] 解释器: %PY_CMD%

if not exist ".venv\Scripts\python.exe" (
    echo [2/4] 创建虚拟环境 .venv ...
    %PY_CMD% -m venv .venv
    if errorlevel 1 goto fail
) else (
    echo [2/4] 已有 .venv，跳过创建
)

echo [3/4] 安装完整依赖 (.[full] 包含 com, pdf, office)...
".venv\Scripts\python.exe" -m pip install --upgrade pip -i https://pypi.tuna.tsinghua.edu.cn/simple >nul 2>nul
".venv\Scripts\python.exe" -m pip install -e ".[full]" -i https://pypi.tuna.tsinghua.edu.cn/simple
if errorlevel 1 (
    echo [提示] 镜像源失败，改用官方源 ...
    ".venv\Scripts\python.exe" -m pip install -e ".[full]"
    if errorlevel 1 goto fail
)

echo [4/4] 验证模块导入...
".venv\Scripts\python.exe" -c "import fastmcp, ezdxf, pydantic, PIL; print('OK: fastmcp/ezdxf/pydantic/Pillow imported')"
if errorlevel 1 goto fail

echo.
echo ==========================================================
echo  部署完成！
echo  Python 路径: %TARGET_DIR%\.venv\Scripts\python.exe
echo  Server 入口: %TARGET_DIR%\server.py
echo  请参考本目录 "说明.md" 将配置添加到你的 MCP 客户端。
echo ==========================================================
pause
exit /b 0

:fail
echo.
echo [失败] 部署未完成，请检查网络或 Python 版本（需 3.11+）。
pause
exit /b 1
