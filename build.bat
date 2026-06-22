@echo off
setlocal enabledelayedexpansion

REM ============================================================
REM DPSDParametricModel - Build Script (VS2015 x64)
REM Refer to .github\开发经验总结.md for environment details
REM ============================================================

set "CREO=D:\PTC\Creo 4.0\M150\Common Files"
set "OTK_INC=!CREO!\otk\otk_cpp\include"
set "PROTK_INC=!CREO!\protoolkit\includes"
set "OTK_LIB=!CREO!\otk\otk_cpp\x86e_win64\obj"
set "PROTK_LIB=!CREO!\protoolkit\x86e_win64\obj"

set "SRCDIR=%~dp0DPSDParametricModel"
set "OUTDIR=%~dp0x64\Release"
if not exist "!OUTDIR!" mkdir "!OUTDIR!"

call "C:\Program Files (x86)\Microsoft Visual Studio 14.0\VC\bin\amd64\vcvars64.bat"

set INCLUDE=!OTK_INC!;!PROTK_INC!;%INCLUDE%

REM ============================================================
REM Compile all source files
REM ============================================================
echo.
echo === Compiling DPSDParametricModel ===

cl /c /MT /GS /fp:precise /EHsc /DPRO_MACHINE=36 /DPRO_OS=4 /DUSE_ANSI_IOSTREAMS /DPRO_USE_VAR_ARGS /DNDEBUG /Fo"!OUTDIR!\\" "!SRCDIR!\main.cpp" "!SRCDIR!\Axis.cpp" "!SRCDIR!\DatumPlane.cpp" "!SRCDIR!\Extrusion.cpp" "!SRCDIR!\GuiCInterface.cpp" "!SRCDIR!\Hole.cpp" "!SRCDIR!\Lextrusion.cpp" "!SRCDIR!\ParametricModel.cpp" "!SRCDIR!\UtilityHelperClass.cpp"
if errorlevel 1 goto :error

REM ============================================================
REM Link DLL
REM ============================================================
echo.
echo === Linking DPSDParametricModel.dll ===

link /DLL /subsystem:console /machine:amd64 /ignore:4049 /ignore:4219 /ignore:4217 /OUT:"!OUTDIR!\DPSDParametricModel.dll" "!OUTDIR!\main.obj" "!OUTDIR!\Axis.obj" "!OUTDIR!\DatumPlane.obj" "!OUTDIR!\Extrusion.obj" "!OUTDIR!\GuiCInterface.obj" "!OUTDIR!\Hole.obj" "!OUTDIR!\Lextrusion.obj" "!OUTDIR!\ParametricModel.obj" "!OUTDIR!\UtilityHelperClass.obj" "!PROTK_LIB!\protk_dll_NU.lib" "!PROTK_LIB!\ucore.lib" "!PROTK_LIB!\udata.lib" libcmt.lib kernel32.lib user32.lib wsock32.lib advapi32.lib winspool.lib mpr.lib netapi32.lib psapi.lib gdi32.lib shell32.lib comdlg32.lib ole32.lib ws2_32.lib
if errorlevel 1 goto :error

echo.
echo ============================================================
echo Build SUCCESSFULLY
echo   !OUTDIR!\DPSDParametricModel.dll
echo ============================================================
goto :end

:error
echo.
echo Build FAILED (exit code %ERRORLEVEL%)
exit /b 1

:end
