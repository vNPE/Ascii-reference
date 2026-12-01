# ASCII Reference

A small C program that prints the complete ASCII table directly in your terminal. It uses ANSI colors and automatically adapts its layout to the terminal width, providing a quick offline reference for ASCII values from `0` to `127`.

![ASCII Reference running in a terminal](screenshot.png)

## Features

- Displays all 128 ASCII values
- Shows control-character names such as `NUL`, `LF`, `ESC`, and `DEL`
- Uses ANSI colors for readability
- Adapts the number of columns to the terminal width
- Requires no third-party libraries
- Works completely offline

## Installation

### Get the source

Clone the repository and enter its directory:

```sh
git clone https://github.com/vNPE/Ascii-reference.git
cd Ascii-reference
```

### Linux

Requirements:

- A C compiler on your `PATH`: `gcc`, `clang`, or `cc`
- `sudo` privileges to install into `/bin`

Run [install.sh](install.sh) from the repository directory:

```sh
sh install.sh
```

The script selects the first available compiler in the order `gcc`, `clang`, `cc`, verifies administrator access, compiles `asciiReference.c`, and moves the executable to `/bin/ascii` for system-wide use.

If no supported compiler is found or administrator authentication fails, the installation stops without installing the program.

### Windows

Requirements:

- A working Windows C toolchain: GCC (MinGW-w64), Clang, or MSVC (`cl`), with the compiler available on `PATH`
- Windows PowerShell (`powershell.exe`), used to save your user `PATH`

For MSVC or Clang targeting the Microsoft toolchain, install **Build Tools for Visual Studio** with the **Desktop development with C++** workload. Include **MSVC Build Tools for x64/x86** and a **Windows SDK**. These provide the headers, libraries, and linker needed to build the program. Use a **Developer Command Prompt for Visual Studio**, such as the x64 Native Tools Command Prompt, to load the build environment. See [Microsoft's command-line setup guide](https://learn.microsoft.com/en-us/cpp/build/building-on-the-command-line).

From the repository directory, run [install.bat](install.bat) in Command Prompt:

```bat
install.bat
```

Or run it from PowerShell with the same compiler environment configured:

```powershell
.\install.bat
```

You can also double-click `install.bat` if your compiler and its dependencies are available without a developer prompt. The script waits for a keypress after a successful installation so you can read the result.

The script will:

1. Select the first available compiler in the order `gcc`, `clang`, `cl`.
2. Compile `asciiReference.c` into `ascii.exe`.
3. Install it at `%LOCALAPPDATA%\Programs\asciiReference\ascii.exe`.
4. Add the installation directory to your persistent **user PATH**, avoiding duplicate saved entries.

The Windows installer does not require administrator privileges. It installs for your account only.

After installation, **fully close and reopen your terminal application** to load the saved PATH. For an integrated terminal, restart its host application if needed. No Windows reboot is required. Running the installer from an existing Command Prompt also updates that prompt's PATH immediately.

## Usage

After installation, run the program from any terminal with the installation directory on its PATH:

```text
ascii
```

The table automatically adjusts to the current terminal width. Use a terminal that supports ANSI colors.

## Manual compilation

These commands build and run a local executable without installing it or changing PATH. Run them from the repository directory.

### Linux

```sh
gcc asciiReference.c -o ascii
./ascii
```

You can replace `gcc` with `clang` or `cc`.

### Windows

With a configured Clang toolchain:

```bat
clang asciiReference.c -o ascii.exe
.\ascii.exe
```

GCC (MinGW-w64) accepts the same flags; replace `clang` with `gcc`.

With MSVC, use a Developer Command Prompt:

```bat
cl /nologo asciiReference.c /Fe:ascii.exe
.\ascii.exe
```

## Troubleshooting on Windows

- **No compiler found:** make sure `gcc`, `clang`, or `cl` is available in the terminal running the installer. Use a Developer Command Prompt for MSVC.
- **`stdio.h` or `windows.h` not found:** a compiler executable alone is not a complete toolchain. For Clang targeting Microsoft or MSVC, check that the MSVC tools and Windows SDK are installed, then retry from a Developer Command Prompt.
- **`ascii` is not recognized after installation:** restart the terminal application, check that `%LOCALAPPDATA%\Programs\asciiReference\ascii.exe` exists, and verify that its directory is listed in your user PATH.

## Uninstallation

### Linux

Remove the globally installed executable with:

```sh
sudo rm /bin/ascii
```

### Windows

1. Open `%LOCALAPPDATA%\Programs` in File Explorer and delete the `asciiReference` folder.
2. Open **Edit environment variables for your account** from Start. Edit **Path** under your user variables and remove the entry pointing to that folder.
3. Close and reopen your terminal application.

## Platform support

The source includes terminal-size detection for Linux and Windows. Both platforms have installation scripts: `install.sh` for Linux and `install.bat` for Windows.
