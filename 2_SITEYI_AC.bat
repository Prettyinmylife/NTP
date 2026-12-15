@echo off
cd /d "%~dp0"
if not exist "araclar\siteyi_ac.ps1" (
  echo.
  echo   Once klasoru ZIP dosyasindan cikar, sonra bu dosyayi calistir.
  echo.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "araclar\siteyi_ac.ps1" %*
set SONUC=%ERRORLEVEL%
echo.
pause
exit /b %SONUC%
