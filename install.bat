@echo off
echo =======================================================
echo  SoapySDR Wheel Installer for Windows
echo =======================================================
echo.

:: Detect Python Version
python -c "import sys; print(f'Detected Python version: {sys.version_info.major}.{sys.version_info.minor}')"
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in your PATH.
    pause
    exit /b 1
)

python -c "import sys; sys.exit(0 if sys.version_info.major == 3 and sys.version_info.minor in [12, 13] else 1)"
if %errorlevel% neq 0 (
    echo [WARNING] This repository provides wheels for Python 3.12 and 3.13.
    echo Installation might fail if your python version differs.
)

:: Find correct wheel
python -c "import sys; print('SoapySDR-0.8.1-cp313-cp313-win_amd64.whl' if sys.version_info.minor == 13 else 'SoapySDR-0.8.1-cp312-cp312-win_amd64.whl')" > temp_whl.txt
set /p WHEEL=<temp_whl.txt
del temp_whl.txt

if not exist "%WHEEL%" (
    echo [ERROR] Could not find the appropriate wheel file "%WHEEL%" in this directory.
    pause
    exit /b 1
)

echo [INFO] Installing %WHEEL%...
pip install --force-reinstall --no-index --find-links=. "%WHEEL%"
if %errorlevel% neq 0 (
    echo [ERROR] Installation failed.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] SoapySDR has been installed successfully!
echo Running verification test...
python -c "import SoapySDR; print('Import success! Version:', SoapySDR.getLibVersion(), 'Devices:', SoapySDR.Device.enumerate())"
echo.
pause
