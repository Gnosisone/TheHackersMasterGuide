@echo off
echo Starting The Ethical Operator website...
echo Open http://localhost:8080 to preview locally
echo Press Ctrl+C to stop
cd /d "%~dp0"
python -m http.server 8080
