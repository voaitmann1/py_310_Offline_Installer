@echo off

set PYTHON=C:\Users\user\AppData\Local\Programs\Python\Python310\python.exe
set BASE=L:\Python_Offline_Repo

echo Creating ML environment...

if exist %BASE%\envs\ml_env rmdir /s /q %BASE%\envs\ml_env

%PYTHON% -m venv %BASE%\envs\ml_env

call %BASE%\envs\ml_env\Scripts\activate

echo Installing ML packages...

python -m pip install --no-index --find-links=%BASE%\wheels -r %BASE%\requirements\ml.txt

echo TEST torch + tensorflow...

python -c "import torch; import tensorflow; print('ML OK')"

pause