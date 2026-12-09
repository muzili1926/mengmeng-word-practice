@echo off
setlocal
chcp 65001 >nul
title 猛猛背单词
if exist "%~dp0runtime\node.exe" (
  "%~dp0runtime\node.exe" "%~dp0server.mjs" --open
) else (
  where node.exe >nul 2>nul || goto missing
  node.exe "%~dp0server.mjs" --open
)
if errorlevel 1 pause
exit /b
:missing
echo 请下载并完整解压 Windows x64 免安装包，再双击 run.bat。
pause
exit /b 1
