@echo off
setlocal
pushd "%~dp0" || exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -STA -ExecutionPolicy RemoteSigned -File ".\Baslat.ps1" -No 21
set "RC=%errorlevel%"
popd
if not "%RC%"=="0" (
  echo Arac baslatilamadi. REHBER.txt dosyasini kontrol edin.
  pause
)
exit /b %RC%
