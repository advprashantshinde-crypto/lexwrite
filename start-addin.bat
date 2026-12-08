@echo off
title LexWrite Legal - Word Add-in Server
where npx >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed or not in PATH.
  echo Please install Node.js LTS from https://nodejs.org and re-run this script.
  pause
  exit /b 1
)
if not exist "%USERPROFILE%\.office-addin-dev-certs\localhost.crt" (
  echo Installing trusted localhost certificate for Word...
  call npx --yes office-addin-dev-certs install
)
echo Starting LexWrite Legal add-in server at https://localhost:3000 ...
echo Keep this window open while using the add-in in Microsoft Word.
npx --yes http-server "%~dp0." -S -C "%USERPROFILE%\.office-addin-dev-certs\localhost.crt" -K "%USERPROFILE%\.office-addin-dev-certs\localhost.key" -p 3000 --cors
pause
