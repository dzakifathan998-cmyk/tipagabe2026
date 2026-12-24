@echo off
chcp 65001 >nul
set "SRC=C:\Users\BataraKresna\Downloads\photo_couple_wrapped"
set "DST=%~dp0assets\videos"

if not exist "%DST%" mkdir "%DST%"

echo Menyalin 5 video ke "%DST%"...
for %%F in (
  "WhatsApp Video 2026-12-25 at 02.36.12 (1).mp4"
  "WhatsApp Video 2026-12-25 at 02.36.12 (2).mp4"
  "WhatsApp Video 2026-12-25 at 02.36.12 (3).mp4"
  "WhatsApp Video 2026-12-25 at 02.36.12.mp4"
  "WhatsApp Video 2026-12-25 at 02.40.09.mp4"
) do (
  if exist "%SRC%\%%~F" (
    copy /Y "%SRC%\%%~F" "%DST%\%%~F" >nul
    echo   [OK] %%~F
  ) else (
    echo   [TIDAK DITEMUKAN] %%~F
  )
)
echo.
echo Selesai! Silakan buka index.html atau unggah folder ini ke Netlify / Vercel / GitHub Pages.
pause
