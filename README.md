# SoapySDR Pre-compiled Python Wheels (Windows & Linux)

[![Python Support](https://img.shields.io/badge/python-3.12%20%7C%203.13-blue.svg)](https://www.python.org/)
[![Platform Support](https://img.shields.io/badge/platform-windows%20%7C%20linux-lightgrey.svg)](https://github.com/Thanatos9404/SoapySDR)
[![License](https://img.shields.io/badge/License-BSL%201.0-orange.svg)](https://opensource.org/licenses/BSL-1.0)

Welcome to the pre-compiled Python binary wheels repository for **SoapySDR 0.8.1**! 

Currently, the official `soapysdr` library on PyPI only distributes source tarballs, which requires compiling from source using C++ compilers, SWIG, and header mappings. This can be extremely painful on Windows or offline target systems. 

This repository provides **fully self-contained, statically linked binary wheels** (`.whl`) for:
- **Windows (Python 3.12)**: 64-bit AMD64
- **Windows (Python 3.13)**: 64-bit AMD64
- **Linux (Python 3.13)**: 64-bit x86_64

---

## 🚀 Why These Wheels? (Under the Hood)

Standard dynamic compilation of SoapySDR on Windows using MinGW typically creates dependencies on GNU runtime DLLs like `libwinpthread` and `libstdc++`. When loaded inside an MSVC-built Python interpreter, this mismatch causes the infamous **`DLL initialization routine failed (WinError 1114)`** crash.

**How we solved it:**
- **Static Linking**: All GCC/C++ runtime libraries are statically compiled directly into the binary loader wrapper (`_SoapySDR.pyd` and `libSoapySDR.dll`). No external compiler runtimes are required!
- **Zero Thread-Initializer Conflicts**: Compiling with standard thread flags disabled avoids dynamic constructor thread locking in Windows.
- **Embedded DLL Loading**: The python wrapper is dynamically patched to automatically configure Windows Python 3.8+'s DLL directories using `os.add_dll_directory` pointing to the install folder, meaning you can just `import SoapySDR` with zero path configuration.

---

## 📦 Installation Guide

### Quick Install (Using Helper Scripts)
- **Windows**: Double-click `install.bat`
- **Linux**: Run `chmod +x install.sh && ./install.sh`

### Manual Offline Installation

If your target machine is offline, download the correct wheel file from this folder and run:

#### Windows
```powershell
pip install --no-index --find-links=. SoapySDR-0.8.1-cp313-cp313-win_amd64.whl
# Or for Python 3.12:
pip install --no-index --find-links=. SoapySDR-0.8.1-cp312-cp312-win_amd64.whl
```

#### Linux
```bash
pip install --no-index --find-links=. SoapySDR-0.8.1-cp313-cp313-linux_x86_64.whl
```

### Verification
Run the verification script `test_import.py`:
```bash
python test_import.py
```

---

## 🛠️ Build and Compilation Details

For transparency and reproducible builds:
- **Windows Wheels** were cross-compiled using the `x86_64-w64-mingw32` toolchain in a WSL Ubuntu environment targeting MSVC Python headers.
- **Linux Wheels** were compiled natively on Ubuntu 24.04 with RPATH configured dynamically to `$ORIGIN` so that the python extension resolves `libSoapySDR.so` relative to its own folder structure.

---

## 🤝 Credits & Attributions

This repository packages binaries built from the official SoapySDR library. All credits for the architecture and implementation go to the original creators:
- **Josh Blum** and the **Pothosware** team (https://github.com/pothosware/SoapySDR).
- Contributions from the SDR community.

---

## 📄 License

- The **SoapySDR source code** and these packaged wheels are distributed under the **Boost Software License, Version 1.0 (BSL-1.0)**.
- See the [LICENSE](LICENSE) file for details.
