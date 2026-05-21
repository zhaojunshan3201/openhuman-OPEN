# OpenHuman USB Portable — Design Spec

**Date:** 2026-05-19
**Status:** Approved

## Overview

Build OpenHuman from source on this machine, extract build artifacts, and package everything into `C:\tmp\openhumanU` so the entire application runs directly from a USB drive with no installation required. All user data stays on the USB via `OPENHUMAN_WORKSPACE` env var.

## Architecture

```
C:\tmp\openhumanU\
├── bin\                    # Compiled binaries + CEF runtime
│   ├── openhuman.exe
│   ├── openhuman-core.exe
│   ├── libcef.dll
│   ├── chrome_elf.dll
│   ├── icudtl.dat
│   ├── snapshot_blob.bin
│   ├── v8_context_snapshot.bin
│   ├── locales/
│   ├── swiftshader/
│   └── resources/
├── data\                   # OPENHUMAN_WORKSPACE target (~/.openhuman equivalent)
└── 启动OpenHuman.bat       # Portable launcher
```

## Build Pipeline

### Prerequisites (install on this machine only)

- Node.js 24+ (currently missing)
- pnpm 10.10.0 (currently has 11.1.2, needs downgrade)
- CMake (currently missing)
- Ninja (currently missing)
- VS Build Tools with C++ toolchain (to be verified)

### Build steps

1. `git submodule update --init --recursive` — pulls vendor/tauri-cef, downloads CEF binary
2. `pnpm install` — npm dependencies
3. `pnpm build` — frontend (Vite) + Rust (cargo build --release)
4. `pnpm tauri build` — Tauri packaging, generates MSI/NSIS in `target/release/bundle/`
5. Extract artifacts from `app/src-tauri/target/release/` to `bin/`

### Portable launcher (`启动OpenHuman.bat`)

```batch
@echo off
set "OPENHUMAN_WORKSPACE=%~dp0data"
start "" "%~dp0bin\openhuman.exe"
```

## Key Technical Details

### Data path control

OpenHuman resolves its data directory via:
1. `OPENHUMAN_WORKSPACE` env var (highest priority)
2. Defaults to `~/.openhuman`

Setting this to a relative path on the USB ensures all data (memory tree, Obsidian wiki, config, logs, SQLite) follows the drive.

### CEF runtime

OpenHuman uses a vendored `tauri-runtime-cef` (not standard WebView2). CEF binaries are auto-downloaded by the build script and bundled into the Tauri output. The `tauri build` step collects all required DLLs and resource files.

## Risks

| Risk | Mitigation |
|------|------------|
| VS Build Tools missing → CEF build fails | Verify `cl.exe` in PATH before full build |
| pnpm version mismatch (needs 10.10.0) | `npm i -g pnpm@10.10.0` |
| Submodule fetch slow | Use `--depth 1` shallow clone |
| CEF binary download (~500MB) may be slow | Build script supports resume |
| Target machine lacks VC++ runtime | Most Windows 10/11 machines already have it |

## Target Machine Requirements

- Windows 10/11 x64
- No software installation needed
- VC++ Redistributable (pre-installed on nearly all Windows machines)

## Success Criteria

- `启动OpenHuman.bat` launches the app on this machine without running the installer
- `OPENHUMAN_WORKSPACE` points to `.\data` relative to the batch file
- App creates `data/` directory on first launch and stores all user data there
- The entire `C:\tmp\openhumanU` directory can be copied to any Windows 10/11 x64 machine and run
