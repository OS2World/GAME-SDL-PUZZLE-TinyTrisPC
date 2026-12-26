@echo off
REM ============================================================
REM Build TinyTris v2.3 (SDL3 port) for OS/2 (ArcaOS)
REM Toolchain: GCC 9 / kLIBC + SDL3 + SDL3_mixer (LIB-SDL3)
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
if "%UNIXROOT%" == "" set UNIXROOT=C:
set PATH=C:\usr\bin;%PATH%
set C_INCLUDE_PATH=C:/usr/include;C:/usr/include/os2tk45
set LIBRARY_PATH=C:/usr/lib
make -f makefile.os2 clean
make -f makefile.os2 %1 > compile.log 2>&1
echo. >> compile.log
echo ==== environment diagnostics ==== >> compile.log
echo UNIXROOT="%UNIXROOT%" >> compile.log
make --version >> compile.log 2>&1
endlocal
