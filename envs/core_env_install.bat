@echo off

set PYTHON=C:\Users\user\AppData\Local\Programs\Python\Python310\python.exe
set BASE=L:\Python_Offline_Repo

echo Creating core environment...

%PYTHON% -m venv %BASE%\envs\core_env

call %BASE%\envs\core_env\Scripts\activate

echo Installing packages...
%PYTHON% -m pip install --no-index --find-links=%BASE%\wheels -r %BASE%\requirements\core.txt

echo TEST matplotlib...
%PYTHON% -c "import matplotlib; print('matplotlib OK')"

pause