@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ANIMAGIC - запуск сайту
echo Перевіряю Flask...
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo Не вдалося встановити Flask. Перевір, чи встановлений Python.
  pause
  exit /b 1
)
start "" http://127.0.0.1:5000/
python app.py
pause
