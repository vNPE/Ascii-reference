@echo off

cd /d "%~dp0" || exit /b 1
set "installDir=%LOCALAPPDATA%\Programs\asciiReference"

set "compiler="
echo Checking for a C compiler...

where gcc >nul 2>nul
if not errorlevel 1 (
    set "compiler=gcc"
) else (
    echo gcc not found
)

if not defined compiler (
    where clang >nul 2>nul
    if not errorlevel 1 (
        set "compiler=clang"
    ) else (
        echo clang not found
    )
)

if not defined compiler (
    where cl >nul 2>nul
    if not errorlevel 1 (
        set "compiler=cl"
    ) else (
        echo cl not found
    )
)

if not defined compiler (
    echo Error: no compiler found.
    pause
    exit /b 1
) else (
    echo Using %compiler% to compile the program...
)

if "%compiler%"=="cl" (
    %compiler% /nologo asciiReference.c /Fe:ascii.exe
) else (
    %compiler% asciiReference.c -o ascii.exe
)

if errorlevel 1 (
    echo Error: compilation failed.
    pause
    exit /b 1
)

if not exist "%installDir%\" (
    echo Creating folder "%installDir%"...
    mkdir "%installDir%" || exit /b 1
) else (
    echo Folder "%installDir%" already exists. Using it.
)

echo Moving ascii.exe to "%installDir%\ascii.exe"...
MOVE /Y "ascii.exe" "%installDir%\ascii.exe"

if errorlevel 1 (
    echo Error: could not move ascii.exe to "%installDir%\ascii.exe".
    pause
    exit /b 1
)

rem Save the user PATH for future sessions, avoiding duplicate entries.
echo Adding "%installDir%" to your user PATH...
powershell.exe -NoProfile -NonInteractive -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$directory = $env:installDir;" ^
    "$userPath = [Environment]::GetEnvironmentVariable('Path', 'User');" ^
    "$entries = @($userPath -split ';' | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_.Trim().Trim([char]34)).TrimEnd('\') });" ^
    "if ($entries -notcontains $directory.TrimEnd('\')) {" ^
    "    $newPath = if ([string]::IsNullOrEmpty($userPath)) { $directory } elseif ($userPath.EndsWith(';')) { $userPath + $directory } else { $userPath + ';' + $directory };" ^
    "    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User');" ^
    "}"

if errorlevel 1 (
    echo Error: could not update your user PATH.
    pause
    exit /b 1
)

rem Make the command available in the current Command Prompt too.
set "PATH=%PATH%;%installDir%"

echo Installation complete. Open a new terminal and run "ascii".
pause
exit /b 0