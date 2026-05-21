@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo vcvars64.bat failed!
    exit /b 1
)
set LIBCLANG_PATH=C:\Program Files\LLVM\bin
set PATH=C:\Program Files\LLVM\bin;C:\node;C:\tmp\tools;%PATH%
echo INCLUDE=%INCLUDE%
echo LIBCLANG_PATH=%LIBCLANG_PATH%
cd /d C:\tmp\openhumanU
cargo build --release --manifest-path app\src-tauri\Cargo.toml 2>&1
exit /b %ERRORLEVEL%
