@echo off
setlocal
pushd "%~dp0" || exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy RemoteSigned -File ".\Baslat.ps1"
set "RC=%errorlevel%"
popd
if not "%RC%"=="0" pause
exit /b %RC%
