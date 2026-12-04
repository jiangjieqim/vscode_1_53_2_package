@echo off
chcp 65001 >nul
setlocal

REM ============ 配置区 ============
REM 提交信息（可带时间戳）
set "MSG=auto commit %date% %time%"

REM ================================

REM 切换到脚本所在目录（如希望操作"当前工作目录"，删除下面这行即可）
cd /d "%~dp0"

echo [1/4] 检查 Git 仓库...
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo 错误：当前目录不是 Git 仓库，正在初始化...
    git init
    if errorlevel 1 (
        echo 初始化失败，退出。
        goto :end
    )
)

echo [2/4] 添加当前目录所有更改...
git add .
if errorlevel 1 (
    echo git add 失败，退出。
    goto :end
)

echo [3/4] 提交...
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "%MSG%"
    if errorlevel 1 (
        echo 提交失败，退出。
        goto :end
    )
    echo 提交成功: %MSG%
) else (
    echo 没有需要提交的更改。
)

echo [4/4] 完成。
:end
endlocal
pause