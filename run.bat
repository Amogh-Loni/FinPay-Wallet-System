@echo off
title FinPay - All-in-One Full Stack Launcher
color 0b

echo ===================================================
echo     FINPAY - STUDENT WALLET & PAYMENT SYSTEM
echo ===================================================
echo.
echo [1/3] Verifying and Preparing Backend...
cd /d %~dp0backend
call npm run seed >nul 2>&1

echo [2/3] Launching FinPay Backend API (Port 5000)...
start "FinPay Backend Server" cmd /k "cd /d %~dp0backend && npm start"

echo [3/3] Launching FinPay Frontend Vite UI (Port 5173)...
start "FinPay Frontend Client" cmd /k "cd /d %~dp0frontend && npm run dev"

echo.
echo ===================================================
echo Both Backend and Frontend have been initiated!
echo Opening browser in 3 seconds...
echo ===================================================
timeout /t 3 /nobreak >nul
start http://localhost:5173

echo FinPay is active and running. Press any key to exit this launcher window.
pause >nul
