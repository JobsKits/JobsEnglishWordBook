@echo off
rem Jobs EnglishWordBook: prepare a project-local venv and build. No system packages are changed.
setlocal DisableDelayedExpansion
chcp 65001 >nul
echo Jobs EnglishWordBook - build
echo Project-local .venv only. Missing dependencies: Enter to install; any character to cancel.
echo Output: dist with timestamp. Log: %%TEMP%%\JobsEnglishWordBook-build.log
echo Output: dist\YYYY.MM.DD HH-mm-ss\ using local build time, shared by all artifacts.
echo Build clears old dist. On success, reveal output and launch the packaged app.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -Command "if ([Console]::IsInputRedirected) { exit 1 }; [Console]::Write('Press Enter to continue, or Ctrl+C to cancel. '); $answer = [Console]::ReadLine(); if ($null -eq $answer -or $answer.Length -ne 0) { exit 1 }; exit 0"
if errorlevel 1 exit /b 1
where py >nul 2>nul
if errorlevel 1 goto use_python
py -3 -c "import sys,venv; assert sys.version_info >= (3,11)" >nul 2>nul
if errorlevel 1 goto use_python
py -3 "%~dp0JobsEnglishWordBook\scripts\bootstrap.py" build
set "RESULT=%ERRORLEVEL%"
goto finish
:use_python
python -c "import sys,venv; assert sys.version_info >= (3,11)" >nul 2>nul
if errorlevel 1 goto missing
python "%~dp0JobsEnglishWordBook\scripts\bootstrap.py" build
set "RESULT=%ERRORLEVEL%"
goto finish
:missing
echo Install Python 3.11 or newer from https://www.python.org/downloads/
set "RESULT=1"
:finish
powershell.exe -NoLogo -NoProfile -NonInteractive -Command "$n=$env:RESULT; $color=if($n -eq '0'){'Green'}else{'Red'}; if([Console]::IsOutputRedirected -or (Test-Path Env:NO_COLOR) -or $env:PLAIN_OUTPUT -eq '1' -or $env:TERM -eq 'dumb'){Write-Host ('Exit code: '+$n+'')}else{Write-Host 'Exit code: ' -NoNewline; Write-Host $n -ForegroundColor $color}" || echo Exit code: %RESULT%
exit /b %RESULT%
