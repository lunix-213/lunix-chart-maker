@echo off
chcp 65001 >nul
title LUNIX Chart Maker - Offline Launcher
color 0b

echo ================================================================
echo               ✨ LUNIX CHART MAKER LAUNCHER ✨                   
echo       Studio Bagan Organisasi, Turnamen & Diagram Interaktif    
echo ================================================================
echo.

where node >nul 2>nul
if %ERRORLEVEL% equ 0 (
    echo [INFO] Node.js terdeteksi! Memulai server lokal offline...
    echo [INFO] Membuka LUNIX Chart Maker di browser...
    echo.
    node "%~dp0server.js"
) else (
    echo [INFO] Node.js tidak ditemukan, membuka file HTML langsung...
    echo [INFO] Membuka index.html di browser default...
    echo.
    start "" "%~dp0index.html"
    pause
)
