@echo off
chcp 65001 >nul
echo ========================================
echo   GitHub 仓库初始化脚本
echo ========================================
echo.

:: 检查Git是否安装
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] Git 未安装，请先安装 Git
    echo 下载地址: https://git-scm.com/download/win
    pause
    exit /b 1
)

:: 获取用户输入
set /p REPO_NAME="请输入仓库名称 (如 ml-experiment): "
set /p GITHUB_USER="请输入 GitHub 用户名: "

:: 获取当前目录作为项目根目录
set PROJECT_DIR=%cd%

echo.
echo ========================================
echo   创建仓库目录结构
echo ========================================

:: 创建目录
mkdir code 2>nul
mkdir report 2>nul
mkdir results 2>nul
mkdir images 2>nul
mkdir data 2>nul

echo [OK] 目录创建完成
echo.

:: 初始化Git仓库
echo ========================================
echo   初始化 Git 仓库
echo ========================================
git init
git config user.name "%GITHUB_USER%"
git config user.email "[email protected]"

echo [OK] Git 仓库初始化完成
echo.

:: 创建 .gitignore
echo ========================================
echo   创建 .gitignore
echo ========================================
echo # Python > .gitignore
echo __pycache__/ > .gitignore
echo *.pyc >> .gitignore
echo .env >> .gitignore
echo data/*.tsv >> .gitignore
echo data/*.csv >> .gitignore
echo results/*.png >> .gitignore
echo. >> .gitignore
echo # IDE >> .gitignore
echo .vscode/ >> .gitignore
echo .idea/ >> .gitignore
echo *.egg-info/ >> .gitignore

echo [OK] .gitignore 创建完成
echo.

:: 创建 README.md
echo ========================================
echo   创建 README.md
echo ========================================
(
echo # %REPO_NAME%
echo.
echo ## 实验说明
echo.
echo 本仓库用于机器学习实验记录。
echo.
echo ## 目录结构
echo.
echo - code/ - 实验代码
echo - report/ - 实验报告
echo - results/ - 实验结果
echo - images/ - 图片资源
echo - data/ - 数据文件
echo.
echo ## 快速开始
echo.
echo ^```^bash
echo git clone https://github.com/%GITHUB_USER%/%REPO_NAME%.git
echo cd %REPO_NAME%
echo ^```
) > README.md

echo [OK] README.md 创建完成
echo.

:: 创建初始提交
echo ========================================
echo   创建初始提交
echo ========================================
git add .
git commit -m "chore: 初始化仓库结构

- 创建目录结构
- 添加 .gitignore
- 添加 README.md

实验课程: 机器学习

学生: %GITHUB_USER%
日期: %date%"
git branch -M main

echo.
echo ========================================
echo   初始化完成！
echo ========================================
echo.
echo 仓库地址: https://github.com/%GITHUB_USER%/%REPO_NAME%
echo.
echo 下一步:
echo 1. 在 GitHub 上创建同名仓库
echo 2. 运行 git push -u origin main 推送
echo.
pause