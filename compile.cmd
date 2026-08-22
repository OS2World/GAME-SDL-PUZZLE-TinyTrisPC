@echo off
REM ============================================================
REM Build TinyTris v2.3 (SDL2 port) for OS/2 (ArcaOS)
REM Toolchain: GCC 9 / kLIBC + SDL2 + SDL2_mixer (RPM environment)
REM   output : tinytris.exe
REM   log    : compile.log
REM Optional argument: a make goal, e.g. "help" or "DEBUG=1".
REM ============================================================
setlocal
if "%UNIXROOT%" == "" echo ** WARNING: UNIXROOT is not set - RPM/kLIBC tools expected on PATH
REM OMF build (-Zomf): the gcc driver delegates linking to emxomfld,
REM which needs these to pick WLINK (boswars lesson).
set EMXOMFLD_TYPE=WLINK
set EMXOMFLD_LINKER=wl.exe
set EMXOMFLD_PRELINK=0
make -f makefile.os2 clean
(make -f makefile.os2 %1) 2>&1 | tee compile.log
echo. >> compile.log
echo ==== environment diagnostics ==== >> compile.log
echo UNIXROOT="%UNIXROOT%" >> compile.log
make --version >> compile.log 2>&1
endlocal
