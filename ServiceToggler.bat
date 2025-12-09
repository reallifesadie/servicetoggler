@echo off

REM This checks the first paramiter. If it is empty it will exit.
if "%~1"=="" (
    (echo MsgBox "No service was provided.", vbOKOnly+vbExclamation, "Service Toggler") > message.vbs
    echo ERROR: No service was provided. Please provide a service name as an argument to this service.
    goto A
)

set BEFORE_STATUS=
set AFTER_STATUS=
set CHANGE=

for /f "tokens=3 delims=: " %%H in ('sc query %~1 ^| findstr "STATE"') do (
    set BEFORE_STATUS=%%H
)

if "%BEFORE_STATUS%"=="RUNNING" (
    set CHANGE=stop
) else (
    set CHANGE=start
)

echo Atempting to %CHANGE% %~1
net %CHANGE% %~1

for /f "tokens=3 delims=: " %%H in ('sc query %~1 ^| findstr "STATE"') do (
    set AFTER_STATUS=%%H
)

if %BEFORE_STATUS%==%AFTER_STATUS% (
    echo %~1 failed to %CHANGE%.
    (echo MsgBox "%~1 failed to %CHANGE%.", vbOKOnly+vbCritical, "Service Toggler") > message.vbs
) else (
    echo %~1 successfully %CHANGE%ed.
    (echo MsgBox "%~1 successfully %CHANGE%ed.", vbOKOnly+vbInformation, "Service Toggler") > message.vbs
)

:A

start message.vbs