@echo off

set PYTHON=C:\Users\user\AppData\Local\Programs\Python\Python310\python.exe
set BASE=L:\Python_Offline_Repo

echo Checking python...

if not exist "%PYTHON%" (
    echo ERROR: Python not found!
    pause
    exit /b
)

"%PYTHON%" --version

echo Creating hardware environment...

"%PYTHON%" -m venv "%BASE%\envs\hardware_env"

if errorlevel 1 (
    echo ERROR creating venv
    pause
    exit /b
)

call %BASE%\envs\hardware_env\Scripts\activate

echo Installing packages...

python -m pip install --no-index --find-links=%BASE%\wheels -r %BASE%\requirements\hardware.txt

if errorlevel 1 (
    echo ERROR installing packages
    pause
    exit /b
)

echo HARDWARE ENV READY
pause