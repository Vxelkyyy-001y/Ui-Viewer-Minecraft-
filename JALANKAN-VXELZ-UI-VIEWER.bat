@echo off
setlocal
cd /d "%~dp0"
title Vxelz UI Viewer

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js belum terpasang.
  echo Install Node.js 20 LTS dari https://nodejs.org/ lalu jalankan file ini lagi.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo [ERROR] npm tidak ditemukan. Periksa instalasi Node.js.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo [INFO] Memasang dependency pertama kali...
  call npm install
  if errorlevel 1 (
    echo [ERROR] Instalasi dependency gagal.
    pause
    exit /b 1
  )
)

echo [INFO] Menjalankan Vxelz UI Viewer...
echo [INFO] Tekan Ctrl+C untuk menghentikan server lokal.
call npm run dev -- --open
pause
