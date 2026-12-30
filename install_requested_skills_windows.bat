@echo off
setlocal
title RPE Video Studio - Skills Installer
where git >nul 2>nul
if errorlevel 1 (
  echo ERROR: Git is required. Install Git for Windows first.
  pause
  exit /b 1
)
set "ROOT=%~dp0"
set "DEST=%ROOT%.rpe\upstream"
if not exist "%DEST%" mkdir "%DEST%"
echo.
echo RPE will download the six requested public repositories.
echo This downloads source code only; it does not run third-party scripts.
echo.
call :clone guillaumemeyer/watermarks-remover watermarks-remover
call :clone ComposioHQ/awesome-claude-skills awesome-claude-skills
call :clone ToolMonsters/hand-raisers hand-raisers
call :clone AKCodez/identity-eraser identity-eraser
call :clone Oldcircle/geo-sleuth geo-sleuth
call :clone Jakeschincariol/replica-skill replica-skill
echo.
echo Download stage complete. Review each project's README and license before running it.
echo Note: hand-raisers requires Bright Data Pro; identity-eraser requires Claude-in-Chrome.
echo Geo-Sleuth can reveal precise photo locations. Use only photos you own or may analyze.
echo Watermarks-remover service is not started by this installer.
pause
exit /b 0

:clone
if exist "%DEST%\%2\.git" (
  echo [SKIP] %1 already downloaded
) else (
  echo [GET] %1
  git clone --depth 1 https://github.com/%1.git "%DEST%\%2"
  if errorlevel 1 (
    echo [WARN] Could not download %1
  )
)
exit /b 0
