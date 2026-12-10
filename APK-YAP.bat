@echo off
setlocal
title Minik Blok APK
cd /d "%~dp0"
echo.
echo  Minik Blok APK hazirlaniyor...
echo.
if not exist "gradlew.bat" goto ziphata

set "JBR="
if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\java.exe" set "JBR=%ProgramFiles%\Android\Android Studio\jbr"
if not defined JBR if exist "%LOCALAPPDATA%\Programs\Android Studio\jbr\bin\java.exe" set "JBR=%LOCALAPPDATA%\Programs\Android Studio\jbr"
if not defined JBR goto studyoyok
set "JAVA_HOME=%JBR%"

if exist "%LOCALAPPDATA%\Android\Sdk" set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
if not defined ANDROID_HOME goto sdkyok

call gradlew.bat assembleDebug --no-daemon > "derleme-kaydi.txt" 2>&1
if errorlevel 1 goto hata
copy /y "app\build\outputs\apk\debug\app-debug.apk" "MinikBlok.apk" >nul
if errorlevel 1 goto hata
echo  TAMAM. MinikBlok.apk bu klasorde hazir.
explorer /select,"%~dp0MinikBlok.apk"
goto son

:ziphata
echo  Once zip dosyasini klasore cikarin, sonra bu dosyayi oradan calistirin.
goto son
:studyoyok
echo  Android Studio bulunamadi.
echo  https://developer.android.com/studio adresinden kurun, bir kez acip
echo  kurulum sihirbazini bitirin, sonra bu dosyayi yeniden calistirin.
goto son
:sdkyok
echo  Android SDK bulunamadi.
echo  Android Studio'yu bir kez acip kurulum sihirbazini bitirin,
echo  sonra bu dosyayi yeniden calistirin.
goto son
:hata
echo  Derleme tamamlanamadi. Bu klasordeki derleme-kaydi.txt dosyasini Claude'a gonderin.
:son
echo.
pause
