#!/bin/bash
echo "======================================================="
echo " SoapySDR Wheel Installer for Linux"
echo "======================================================="
echo ""

# Detect Python version
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] python3 is not installed or not in your PATH."
    exit 1
fi

PYTHON_VERSION=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
echo "Detected Python version: $PYTHON_VERSION"

if [ "$PYTHON_VERSION" != "3.13" ]; then
    echo "[WARNING] This repository currently provides a Linux wheel for Python 3.13."
    echo "Installation will fail if your python version differs."
fi

WHEEL="SoapySDR-0.8.1-cp313-cp313-linux_x86_64.whl"

if [ ! -f "$WHEEL" ]; then
    echo "[ERROR] Could not find the wheel file $WHEEL in this directory."
    exit 1
fi

echo "[INFO] Installing $WHEEL..."
pip3 install --force-reinstall --no-index --find-links=. "$WHEEL"

if [ $? -ne 0 ]; then
    echo "[ERROR] Installation failed."
    exit 1
fi

echo ""
echo "[SUCCESS] SoapySDR has been installed successfully!"
echo "Running verification test..."
python3 -c "import SoapySDR; print('Import success! Version:', SoapySDR.getLibVersion(), 'Devices:', SoapySDR.Device.enumerate())"
echo ""
