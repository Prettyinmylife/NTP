@echo off
cd /d "%~dp0"
if not exist "YagizGulsen\Database\veritabani_kur.ps1" (
  echo.
  echo   Once klasoru ZIP dosyasindan cikar, sonra bu dosyayi calistir.
  echo.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "YagizGulsen\Database\veritabani_kur.ps1" %*
set SONUC=%ERRORLEVEL%
echo.
pause
exit /b %SONUC%
