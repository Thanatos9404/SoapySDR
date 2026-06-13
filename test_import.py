import SoapySDR

def main():
    print("--------------------------------------------------")
    print(" SoapySDR Installation Verification")
    print("--------------------------------------------------")
    try:
        version = SoapySDR.getLibVersion()
        print(f"[+] Successfully imported SoapySDR!")
        print(f"[+] SoapySDR Library Version: {version}")
        
        devices = SoapySDR.Device.enumerate()
        print(f"[+] Enumerated SDR Devices: {devices}")
        print("--------------------------------------------------")
        print("Everything is working correctly!")
    except Exception as e:
        print(f"[-] Error: {e}")
        print("--------------------------------------------------")

if __name__ == "__main__":
    main()
