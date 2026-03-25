py "-m" "venv" "%CD%\pythonEnv"
call pythonEnv\Scripts\activate.bat
py "-V"
where "python"
py "-m" "pip" "install" "-r" "requirements.txt"
echo "Done setting up Python environment"
