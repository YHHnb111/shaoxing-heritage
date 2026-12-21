@echo off
chcp 65001 >nul
title 绍兴非遗系统 一键启动

echo ============================================
echo   绍兴非遗文化数字展示及资源管理系统
echo   后端 8080 / 后台 5173 / 门户 5174 / 小程序 5175
echo ============================================
echo.

echo [1/4] 启动后端服务...
start "feiyi-backend" cmd /c "set JAVA_HOME=D:\dev\jdk17 && cd /d D:\code\feiyi\backend && D:\dev\maven\bin\mvn.cmd -DskipTests spring-boot:run"
timeout /t 20 /nobreak >nul

echo [2/4] 启动管理后台...
start "feiyi-admin" cmd /c "set PATH=D:\dev\nodejs;%PATH% && cd /d D:\code\feiyi\admin && npm run dev"
timeout /t 3 /nobreak >nul

echo [3/4] 启动门户网站...
start "feiyi-web" cmd /c "set PATH=D:\dev\nodejs;%PATH% && cd /d D:\code\feiyi\web && npm run dev"
timeout /t 3 /nobreak >nul

echo [4/4] 启动小程序 H5...
start "feiyi-uniapp" cmd /c "set PATH=D:\dev\nodejs;%PATH% && cd /d D:\code\feiyi\uniapp && npm run dev:h5"

timeout /t 15 /nobreak >nul
start http://localhost:5174
start http://localhost:5173

echo.
echo 全部服务已拉起，浏览器会自动打开门户与管理后台。
echo 关闭本窗口不影响已启动的服务；停止服务请关闭对应的命令行窗口。
pause
