@echo off
chcp 65001 >nul
echo ========================================
echo   Git Push 推送脚本
echo ========================================
echo.

set REPO_URL=https://github.com/yufengliu123/Bag-of-Words-Meets-Bags-of-Popcorn.git

echo 正在推送到: %REPO_URL%
echo.

git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo   推送成功！
    echo ========================================
    echo.
    echo 仓库地址: %REPO_URL%
    echo.
) else (
    echo.
    echo [错误] 推送失败，请检查网络连接或Git配置
    echo.
)

pause