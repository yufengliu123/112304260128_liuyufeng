@echo off
chcp 65001 >nul
echo ========================================
echo   GitHub 实验提交脚本
echo ========================================
echo.

:: 获取用户输入
set /p EXP_NUM="请输入实验编号 (如 2): "
set /p EXP_TITLE="请输入实验名称 (如 Word2Vec情感分析): "
set /p SCORE="请输入本次实验分数 (如 AUC 0.95): "

:: 获取当前日期时间
for /f "tokens=2 delims==" %%a in ('wmic os get localdatetime /value') do set "dt=%%a"
set DATE=%dt:~0,4%-%dt:~4,2%-%dt:~6,2%

:: 显示提交信息
echo.
echo ========================================
echo   提交信息确认
echo ========================================
echo 实验编号: %EXP_NUM%
echo 实验名称: %EXP_TITLE%
echo 实验分数: %SCORE%
echo 日期: %DATE%
echo.

set /p CONFIRM="确认提交? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo 已取消提交
    pause
    exit /b
)

echo.
echo ========================================
echo   添加文件到暂存区
echo ========================================
git add .

echo.
echo ========================================
echo   创建提交
echo ========================================
git commit -m "exp%EXP_NUM%: %EXP_TITLE% - %SCORE%

日期: %DATE%
实验编号: %EXP_NUM%
实验名称: %EXP_TITLE%
实验结果: %SCORE%

变更文件:
"

:: 显示变更统计
git status --short

echo.
echo ========================================
echo   提交成功！
echo ========================================
echo.
echo 已提交的内容:
echo - code/ - 最新代码
echo - report/ - 实验报告
echo - results/ - 实验结果
echo.
echo 下一步: 运行 git push 推送到 GitHub
echo.
pause