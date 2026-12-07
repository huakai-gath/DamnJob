@echo off
setlocal
chcp 65001 >nul
rem ============================================================
rem  DamnJob launcher
rem    Repo root: gradlew.bat, db\getjobs.db.template
rem    JDK 21: JAVA_HOME or PATH (Eclipse Temurin recommended)
rem ============================================================
set "URL=http://127.0.0.1:9527/"
set "PORT=9527"
set "PROJ=%~dp0"
set "SERVER_ADDRESS=127.0.0.1"
set "JAVA_TOOL_OPTIONS=-Djdk.net.unixdomain.tmpdir=%SystemRoot%\Temp"

rem Already listening -> just open the browser
powershell -NoProfile -Command "$c = Get-NetTCPConnection -LocalPort %PORT% -State Listen -ErrorAction SilentlyContinue; if ($c) { exit 0 } else { exit 1 }"
if %errorlevel%==0 goto open

if not exist "%PROJ%gradlew.bat" (
    echo [ERROR] gradlew.bat not found: "%PROJ%"
    pause
    exit /b 1
)

rem First run: create the SQLite database from the sanitized template.
if not exist "%PROJ%db\getjobs.db" (
    if exist "%PROJ%db\getjobs.db.template" (
        copy /Y "%PROJ%db\getjobs.db.template" "%PROJ%db\getjobs.db" >nul
        echo [INFO] Created db\getjobs.db from template.
    ) else (
        echo [ERROR] Missing db\getjobs.db and db\getjobs.db.template
        pause
        exit /b 1
    )
)

rem JDK 21: prefer JAVA_HOME, otherwise use java from PATH.
rem Gradle's foojay toolchain resolver can download JDK 21 when needed.
if defined JAVA_HOME (
    if exist "%JAVA_HOME%\bin\java.exe" set "Path=%JAVA_HOME%\bin;%Path%"
)
where java >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Java not found. Install Eclipse Temurin 21 and set JAVA_HOME or add it to PATH.
    pause
    exit /b 1
)

rem Node.js + npm are required by the Playwright (patchright) driver task.
where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js not found in PATH. Install Node.js 20.9+ ^(22 LTS recommended^), then reopen this window.
    pause
    exit /b 1
)
where npm >nul 2>nul
if errorlevel 1 (
    echo [ERROR] npm not found in PATH. It is bundled with Node.js; reinstall Node.js.
    pause
    exit /b 1
)

echo [INFO] First run downloads Gradle, Maven dependencies and the patchright driver.
echo [INFO] It can take 5-15 minutes. Do not close the "DamnJob" window.

cd /d "%PROJ%"
start "DamnJob" cmd /c "gradlew.bat bootRun"

rem Poll the port; first run may need to download/build, give it up to 900s.
set /a WAITED=0
:waitloop
ping -n 3 127.0.0.1 >nul
powershell -NoProfile -Command "$c = Get-NetTCPConnection -LocalPort %PORT% -State Listen -ErrorAction SilentlyContinue; if ($c) { exit 0 } else { exit 1 }"
if %errorlevel%==0 goto open
set /a WAITED+=2
if %WAITED% GEQ 900 (
    echo [ERROR] Service did not listen on %PORT% within 900s - check the DamnJob window
    exit /b 1
)
goto waitloop

:open
start "" "%URL%"
exit /b 0
