@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "ROOT=%USERPROFILE%\Documents\UnityClass"
set "DIR=%ROOT%\ddongDodge-%RANDOM%-%RANDOM%"
set "PROJECT=%DIR%\ddongDodge-main"
set "ZIP=%DIR%\project.zip"
mkdir "%DIR%" || goto fail
echo [1/3] Downloading latest project...
curl.exe -fLsS --retry 2 "https://github.com/YoungHolic/ddongDodge/archive/refs/heads/main.zip" -o "%ZIP%" || goto fail
echo [2/3] Extracting...
tar.exe -xf "%ZIP%" -C "%DIR%" || goto fail
del "%ZIP%"
set "SCENE=%PROJECT%\Assets\Scenes\MainGame.unity"
if not exist "%SCENE%" goto fail
set "VER="
for /f "usebackq tokens=1,2" %%A in ("%PROJECT%\ProjectSettings\ProjectVersion.txt") do if "%%A"=="m_EditorVersion:" set "VER=%%B"
if not defined VER goto fail
set "EDITOR=%ProgramFiles%\Unity\Hub\Editor\%VER%\Editor\Unity.exe"
if not exist "%EDITOR%" (
  echo Please install Unity %VER% in the default Unity Hub folder.
  goto fail
)
echo [3/3] Starting Unity %VER%. Please wait for the first import.
echo "%PROJECT%"
start "" "%EDITOR%" -projectPath "%PROJECT%" -openfile "%SCENE%" || goto fail
exit /b 0
:fail
echo Could not open project. Check the internet connection and Unity installation.
echo "%DIR%"
pause
exit /b 1
