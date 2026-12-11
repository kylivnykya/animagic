@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo          ANIMAGIC - запуск сайту
echo ========================================
echo.
echo Перевіряю та встановлюю Flask...
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo.
  echo Не вдалося встановити Flask. Перевір, чи встановлений Python.
  pause
  exit /b 1
)
echo.
echo Відкриваю сайт у браузері...
start "" http://127.0.0.1:5000/
python app.py
pause
