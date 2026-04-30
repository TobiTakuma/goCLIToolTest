# Instration command
## Mac or Linux  
```
curl -fsSL https://raw.githubusercontent.com/TobiTakuma/goCLIToolTest/main/install.sh | sh
```
---
## Windows  

### x86_64 (default)  
```
powershell -Command "Invoke-WebRequest -Uri https://raw.githubusercontent.com/TobiTakuma/goCLIToolTest/main/install.ps1 -OutFile install.ps1; .\install.ps1"
```
### arm64
```
powershell -Command "Invoke-WebRequest -Uri https://raw.githubusercontent.com/TobiTakuma/goCLIToolTest/main/install.ps1 -OutFile install.ps1; .\install.ps1 -Arch arm64"
```
### i386
```
powershell -Command "Invoke-WebRequest -Uri https://raw.githubusercontent.com/TobiTakuma/goCLIToolTest/main/install.ps1 -OutFile install.ps1; .\install.ps1 -Arch i386"
```
