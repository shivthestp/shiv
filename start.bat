@echo off
ECHO.
ECHO ===========================================
ECHO  Static App (shiv) Startup Script
ECHO ===========================================
ECHO.

:: NOTE: Update the path to your Nginx executable here.
SET NGINX_FULL_PATH="C:nginx\nginx.exe" 
SET BASE_DIR=%~dp0

ECHO [STEP 1/3] Checking for Nginx path...
IF NOT EXIST %NGINX_FULL_PATH% (
    ECHO ERROR: Nginx path is incorrect. Please update NGINX_FULL_PATH.
    PAUSE
    EXIT /B 1
)

:: Extract Nginx Directory Path from the full path
FOR %%i IN (%NGINX_FULL_PATH%) DO SET NGINX_DIR=%%~dpi

:: ----------------------------------------------------
:: RELOAD NGINX FROM ITS OWN DIRECTORY FOR RELIABILITY
:: ----------------------------------------------------
ECHO [STEP 2/3] Reloading Nginx configuration...

:: 1. Change to Nginx's installation directory
CD /D "%NGINX_DIR%"

:: 2. Execute Nginx using the full path to the configuration file
:: We use "%BASE_DIR%nginx.conf" which is E:\Code_LAB\nginx.conf
CALL "%NGINX_FULL_PATH%" -c "%BASE_DIR%nginx.conf"

:: 3. Change back to the base directory (optional but good practice)
CD /D "%BASE_DIR%"

ECHO.
ECHO Static app is served by Nginx. Opening in browser...
START http://localhost/shiv/

ECHO.
ECHO Press any key to EXIT this command window.
PAUSE > NUL