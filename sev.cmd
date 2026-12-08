@echo off
rem Chay SkillEvaluator tu venv nam ngoai workspace.
rem Venv phai nam ngoai: thu muc workspace mang nhan Low Mandatory Level, python.exe
rem ben trong bi chan ghi %LOCALAPPDATA% nen khong tao duoc khoa provenance.
rem Gitleaks cai bang winget nam o WinGet\Links, khong co san trong PATH tien trinh moi.
setlocal
set "VENV=%LOCALAPPDATA%\skillevaluator-venv"
set "CLI=%VENV%\Scripts\skillevaluator.exe"
if not exist "%CLI%" (
  echo Chua cai SkillEvaluator tai "%CLI%".
  echo Cai bang: python -m venv "%VENV%"
  echo            "%VENV%\Scripts\python.exe" -m pip install -e "%~dp0SkillEvaluator"
  exit /b 1
)
set "PATH=%PATH%;%LOCALAPPDATA%\Microsoft\WinGet\Links"
"%CLI%" %*
exit /b %ERRORLEVEL%
