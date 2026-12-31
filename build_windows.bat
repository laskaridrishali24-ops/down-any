@echo off
REM Builds dist\DownloadAnything.exe  (run on Windows with Python 3.11+ installed)
REM FFmpeg: place ffmpeg.exe (and ffprobe.exe) in .\bin before building to bundle it. See README.
python -m venv .venv || exit /b 1
call .venv\Scripts\activate.bat
pip install -r requirements-desktop.txt || exit /b 1
set ADD=
if exist bin\ffmpeg.exe set ADD=--add-binary "bin\ffmpeg.exe;bin" --add-binary "bin\ffprobe.exe;bin"
pyinstaller --noconfirm --onefile --windowed --name DownloadAnything --paths src ^
  --add-data "src\download_anything\ui;download_anything\ui" ^
  --collect-submodules yt_dlp --collect-all webview %ADD% desktop\run_desktop.py || exit /b 1
echo Done: dist\DownloadAnything.exe
