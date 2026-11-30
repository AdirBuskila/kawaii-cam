@echo off
rem Serves this folder on localhost (the camera only works over http://localhost, not file://) and opens it.
cd /d "%~dp0"
start "" "http://localhost:8791/"
py -m http.server 8791 --bind 127.0.0.1 2>nul || python -m http.server 8791 --bind 127.0.0.1
