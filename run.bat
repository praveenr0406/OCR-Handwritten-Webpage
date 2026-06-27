@echo off
:: Navigate to the directory of this batch file
cd /d "%~dp0"

:: Check if the virtual environment exists
if not exist venv (
    echo Virtual environment "venv" not found. Creating virtual environment...
    python -m venv venv
    echo Installing requirements...
    call venv\Scripts\activate
    pip install -r requirements.txt
) else (
    echo Activating virtual environment...
    call venv\Scripts\activate
)

echo Starting the Handwritten Text Recognition Web Application...
python app.py
pause
