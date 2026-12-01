@echo off
rem ===================================================================
rem  Anaheim Electronics - appointment letter builder
rem  usage:  build.bat            -> PDF + 1200dpi PNG  (9922 x 14032)
rem          build.bat 600        -> PDF + 600dpi PNG
rem  Only the two deliverables are kept in out\ on success.
rem ===================================================================
setlocal
cd /d "%~dp0"

set DPI=1200
if not "%~1"=="" set DPI=%~1

if not exist out mkdir out

echo [1/3] compiling with xelatex ...
xelatex -interaction=nonstopmode -halt-on-error -output-directory=out main.tex >nul
if errorlevel 1 goto fail
xelatex -interaction=nonstopmode -halt-on-error -output-directory=out main.tex >nul
if errorlevel 1 goto fail

echo [2/3] writing out\Anaheim_Offer.pdf ...
copy /y out\main.pdf out\Anaheim_Offer.pdf >nul
if errorlevel 1 goto fail

echo [3/3] rasterizing PNG at %DPI% dpi ...
pdftoppm -r %DPI% -png -singlefile out\main.pdf out\Anaheim_Offer
if errorlevel 1 goto fail

rem ---- drop every intermediate file, keep only the deliverables -----
del /q out\main.pdf out\main.aux out\main.log out\main.out 2>nul
del /q main.aux main.log main.out 2>nul

echo.
echo   OK  out\Anaheim_Offer.pdf
echo       out\Anaheim_Offer.png  (%DPI% dpi)
echo.
goto end

:fail
echo.
echo   FAILED - see out\main.log
echo.
exit /b 1

:end
endlocal
