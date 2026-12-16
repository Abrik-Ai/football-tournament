@echo off
rem Build helper for Windows (Linux/macOS: use build.sh).
rem
rem   build setup   Download JavaFX for Windows into lib\javafx\
rem                 (run once after cloning; then open the project in any editor)
rem   build jar     Build dist\FootballTournament.jar with JavaFX for
rem                 Windows, Linux and macOS inside, plus data\ and run scripts
rem
rem Only uses JDK tools (javac, jar) and curl (built into Windows 10+).

setlocal
cd /d "%~dp0"

set FX_VERSION=21.0.5
set FX_MODULES=base graphics controls
set FX_PLATFORMS=win linux mac-aarch64
set MAVEN=https://repo1.maven.org/maven2/org/openjfx
set JAR_NAME=FootballTournament.jar
set MAIN_CLASS=view.Launcher

if /i "%~1"=="setup" (
  call :setup || exit /b 1
  echo Done. Open the project in any editor and run view.Launcher.
  exit /b 0
)
if /i "%~1"=="jar" (
  call :build_jar || exit /b 1
  exit /b 0
)
echo Usage: build setup ^| build jar
exit /b 1

:fetch
rem %1=module %2=platform %3=destination
if exist "%~3" exit /b 0
echo   downloading javafx-%~1 (%~2)
curl -fsSL -o "%~3.part" "%MAVEN%/javafx-%~1/%FX_VERSION%/javafx-%~1-%FX_VERSION%-%~2.jar"
if errorlevel 1 (
  del "%~3.part" 2>nul
  echo ERROR: download failed
  exit /b 1
)
move /y "%~3.part" "%~3" >nul
exit /b 0

:setup
echo ==^> JavaFX %FX_VERSION% for win -^> lib\javafx\
if not exist lib\javafx mkdir lib\javafx
for %%m in (%FX_MODULES%) do (
  call :fetch %%m win lib\javafx\javafx-%%m.jar || exit /b 1
)
exit /b 0

:build_jar
call :setup || exit /b 1

echo ==^> JavaFX for all platforms -^> build\fx\
if not exist build\fx mkdir build\fx
for %%p in (%FX_PLATFORMS%) do (
  for %%m in (%FX_MODULES%) do (
    call :fetch %%m %%p build\fx\javafx-%%m-%%p.jar || exit /b 1
  )
)

echo ==^> Compiling
if exist build\classes rmdir /s /q build\classes
if exist dist rmdir /s /q dist
mkdir build\classes
mkdir dist
dir /s /b src\*.java > build\sources.txt
javac --release 21 -encoding UTF-8 -cp "lib\javafx\*" -d build\classes @build\sources.txt
if errorlevel 1 exit /b 1

rem copy non-Java files from src\ (e.g. CSS) next to the classes
robocopy src build\classes /s /xf *.java >nul
if errorlevel 8 exit /b 1

echo ==^> Adding JavaFX (Windows, Linux, macOS) into the jar
pushd build\classes
for %%j in (..\fx\*.jar) do jar xf "%%j"
del /q module-info.class META-INF\MANIFEST.MF META-INF\*.SF META-INF\*.RSA META-INF\*.DSA 2>nul
popd

echo ==^> Packing dist\%JAR_NAME%
jar --create --file "dist\%JAR_NAME%" --main-class %MAIN_CLASS% -C build\classes .
if errorlevel 1 exit /b 1

rem sample data next to the jar (the app reads .\data\*.csv)
robocopy data dist\data /s /xf .gitkeep >nul
if errorlevel 8 exit /b 1

echo @echo off> dist\run.bat
echo cd /d "%%~dp0">> dist\run.bat
echo java -jar %JAR_NAME%>> dist\run.bat
echo pause>> dist\run.bat

echo.
echo Done: dist\ contains %JAR_NAME%, data\, run.bat
echo (Linux/macOS users: java -jar %JAR_NAME%)
echo Test it: double-click dist\run.bat
exit /b 0
