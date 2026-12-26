@echo off
REM Local Windows build script: compiles instagram_dm_tool.py into a
REM standalone dist\InstagramDMTool.exe using PyInstaller.
REM Requires Python 3.8+ installed and available on PATH.

echo === Instagram DM Tool - Windows EXE Builder ===
echo.

python --version >nul 2>&1
if errorlevel 1 (
    echo [!] Python not found on PATH. Install it from https://www.python.org/downloads/
    echo     and check "Add Python to PATH" during installation.
    pause
    exit /b 1
)

echo [1/2] Installing dependencies...
python -m pip install --upgrade pip
pip install --upgrade -r requirements.txt pyinstaller
if errorlevel 1 (
    echo [!] Failed to install dependencies.
    pause
    exit /b 1
)

echo.
echo [2/2] Building EXE ^(this takes 1-2 minutes^)...
pyinstaller --onefile --name InstagramDMTool --clean --noconfirm instagram_dm_tool.py
if errorlevel 1 (
    echo [!] Build failed.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  Done! Your EXE is at: dist\InstagramDMTool.exe
echo  Double-click it to run - no Python needed.
echo ============================================
pause
