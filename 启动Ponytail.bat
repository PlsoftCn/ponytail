@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Ponytail - lazy senior dev mode

set "SKILL_DIR=C:\Users\63212\.agents\skills\ponytail"
set "LAB=D:\GtHbProj\ponytail-lab"

echo ============================================================
echo  Ponytail  (lazy senior dev mode)
echo  source : %~dp0
echo  skill  : %SKILL_DIR%
if exist "%SKILL_DIR%\SKILL.md" (
    echo  status : INSTALLED
) else (
    echo  status : NOT INSTALLED  - copy skills\ponytail\SKILL.md there
)
if exist "%USERPROFILE%\.config\ponytail\config.json" (
    echo  config : %USERPROFILE%\.config\ponytail\config.json
) else (
    echo  config : none  - default level = full
)
echo ============================================================
echo  Commands:  /ponytail lite^|full^|ultra^|off
echo             /ponytail-review   /ponytail-audit   /ponytail-debt
echo             /ponytail-gain     /ponytail-help    /ponytail-task-to-pr
echo             "stop ponytail"    = back to normal mode
echo ============================================================
echo  [1] open SKILL.md          [2] open this folder
echo  [3] open ponytail-lab      [4] pull upstream update
echo  [5] show AGENTS.md         [0] exit
echo ============================================================
set /p CHOICE=choose:

if "%CHOICE%"=="1" start "" notepad "%SKILL_DIR%\SKILL.md"
if "%CHOICE%"=="2" start "" explorer "%~dp0"
if "%CHOICE%"=="3" start "" explorer "%LAB%"
if "%CHOICE%"=="4" goto :pull
if "%CHOICE%"=="5" start "" notepad "%~dp0AGENTS.md"
if "%CHOICE%"=="0" exit /b 0
exit /b 0

:pull
echo.
echo fetching upstream via gh-proxy ...
git fetch upstream --prune
git merge --ff-only upstream/main
echo.
echo local HEAD now:
git log -1 --format="%%h %%ad %%s"
echo.
echo To publish to your fork, run inside an agent:
echo   git push origin main
pause