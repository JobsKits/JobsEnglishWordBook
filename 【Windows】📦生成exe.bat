@echo off
rem Jobs EnglishWordBook: prepare a project-local venv and build. No system packages are changed.
setlocal DisableDelayedExpansion
chcp 65001 >nul
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -Command "$s=@{}; if (-not [Console]::IsOutputRedirected -and -not (Test-Path Env:NO_COLOR) -and $env:TERM -ne 'dumb' -and $env:PLAIN_OUTPUT -ne '1') { $s.ForegroundColor='Green' }; Write-Host @s 'Jobs EnglishWordBook · Windows 打包。仅在项目内准备 Python 依赖。打包会清理旧 dist，完成后打开产物目录并启动应用。日志在 %%TEMP%%\JobsEnglishWordBook-build.log。'; if ([Console]::IsInputRedirected) { exit 1 }; do { [Console]::Write('按回车继续，Ctrl+C 取消。'); $answer=[Console]::ReadLine(); if ($null -eq $answer) { exit 1 } } until ($answer.Length -eq 0); exit 0"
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
