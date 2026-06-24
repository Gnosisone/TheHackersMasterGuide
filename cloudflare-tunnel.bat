@echo off
echo ============================================
echo  The Ethical Operator — Cloudflare Tunnel
echo ============================================
echo.
echo This script starts the site AND creates a
echo public URL via Cloudflare Tunnel.
echo.
echo FIRST TIME? Run: winget install Cloudflare.cloudflared
echo Then run this script again.
echo.
echo Starting local server on port 8080...
start "Book Website" cmd /c "cd /d "%~dp0" && python -m http.server 8080"
timeout /t 2 >nul

echo.
echo Starting Cloudflare Tunnel...
echo Your public URL will appear below in ~5 seconds.
echo (Look for a line like: https://xxxx-xxxx.trycloudflare.com)
echo.
cloudflared tunnel --url http://localhost:8080
