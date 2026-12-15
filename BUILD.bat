@echo off
cd /d "%~dp0"
python -m venv .venv || goto fail
call .venv\Scripts\activate.bat
python -m pip install -r requirements.txt pyinstaller || goto fail
python -m PyInstaller --noconfirm --clean --onefile --windowed --name Glance --collect-data matplotlib --collect-submodules keyring main.py || goto fail
echo Done. Open dist\Glance.exe
pause
exit /b 0
:fail
echo Build failed. Send the error above.
pause
exit /b 1
