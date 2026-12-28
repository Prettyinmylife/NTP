@echo off
title YagizGulsen - kurulum
cd /d "%~dp0"
if not exist "araclar\gereksinimleri_kur.ps1" (
  echo.
  echo   Once klasoru ZIP dosyasindan cikar, sonra bu dosyayi calistir.
  echo.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "araclar\gereksinimleri_kur.ps1"
if not "%ERRORLEVEL%"=="0" goto hata
powershell -NoProfile -ExecutionPolicy Bypass -File "araclar\veritabani_kur.ps1"
if not "%ERRORLEVEL%"=="0" goto hata
powershell -NoProfile -ExecutionPolicy Bypass -File "araclar\siteyi_ac.ps1" %*
if not "%ERRORLEVEL%"=="0" goto hata
exit /b 0

:hata
echo.
echo   Kurulum tamamlanmadi. Yukaridaki yaziya bak, sonra bu dosyayi yeniden calistir.
echo.
pause
exit /b 1
