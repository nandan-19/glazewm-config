@echo off
:: 1. Ensure the Windows folder and file exist
if not exist "C:\Users\nanda\cp" mkdir "C:\Users\nanda\cp"
if not exist "C:\Users\nanda\cp\cp.cpp" type NUL > "C:\Users\nanda\cp\cp.cpp"

:: 2. Launch Microsoft Edge to Codeforces
start msedge.exe "https://codeforces.com"

:: Wait 1 second for GlazeWM to tile it
timeout /t 1 /nobreak > NUL

:: 3. Launch Windows Terminal -> WSL -> Neovim (accessing the Windows path)
:: This splits the screen in half (Top Right)
start wt.exe wsl.exe -e sh -c "cd /mnt/c/Users/nanda/cp && nvim cp.cpp"

:: Wait 1 second
timeout /t 1 /nobreak > NUL

:: 4. Launch Windows Terminal -> Native PowerShell (pwsh)
:: The -d flag tells Windows Terminal to start in that specific directory
:: This splits the Neovim window (Bottom Right)
start wt.exe -d "C:\Users\nanda\cp" pwsh.exe
