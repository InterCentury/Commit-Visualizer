@echo off
setlocal
where git >nul 2>nul || (echo Git is not installed or not on PATH.& goto :fail)

echo Paste or drag your repository folder here, then press Enter.
echo Leave it empty to use the folder this file is in.
set "REPO="
set /p "REPO=Repository folder: "
if not defined REPO set "REPO=%~dp0."
set "REPO=%REPO:"=%"

rem Git finds the .git folder from the repo, any subfolder, or .git itself
set "GITDIR="
for /f "delims=" %%g in ('git -C "%REPO%" rev-parse --absolute-git-dir 2^>nul') do set "GITDIR=%%g"
if not defined GITDIR (echo No Git history found in that folder.& goto :fail)

for %%d in ("%GITDIR%\..") do set "NAME=%%~nxd"
if not defined NAME set "NAME=repo"
if not exist "%USERPROFILE%\Downloads" mkdir "%USERPROFILE%\Downloads"
set "OUT=%USERPROFILE%\Downloads\%NAME%.history"

git --git-dir="%GITDIR%" log --all --topo-order --reverse --date=iso-strict --decorate=short --pretty=format:"%%x1e%%h%%x1f%%p%%x1f%%an%%x1f%%ad%%x1f%%B%%x1f%%D" --output="%OUT%"
if errorlevel 1 (echo Could not read the history.& goto :fail)

echo.
echo Saved: "%OUT%"
pause
exit /b 0

:fail
pause
exit /b 1
