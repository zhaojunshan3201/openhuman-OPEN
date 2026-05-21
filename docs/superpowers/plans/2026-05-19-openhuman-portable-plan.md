# OpenHuman USB Portable — Implementation Plan

> **Goal:** Build OpenHuman from source, extract artifacts, and package into `C:\tmp\openhumanU` for direct USB execution.

**Architecture:** Portable launcher sets `OPENHUMAN_WORKSPACE` to USB-relative `.\data`, then launches the compiled `openhuman.exe` with all CEF runtime files bundled.

**Tech Stack:** Node.js 24+, pnpm 10.10.0, Rust 1.93+, CMake, Ninja, VS Build Tools

---

### Task 1: Install missing toolchain

- [ ] Install Node.js 24+ via winget
- [ ] Downgrade pnpm to 10.10.0 (`npm i -g pnpm@10.10.0`)
- [ ] Install CMake via winget
- [ ] Download Ninja to a PATH-accessible location
- [ ] Verify VS Build Tools (`cl.exe` available)

### Task 2: Initialize submodules

- [ ] `git submodule update --init --recursive` at `C:\tmp\openhumanU`
- [ ] Verify `vendor/tauri-cef` populated
- [ ] Verify CEF binary auto-download triggered

### Task 3: Install npm dependencies

- [ ] `pnpm install` at repo root
- [ ] Verify `node_modules` created

### Task 4: Build the project

- [ ] `pnpm build` (frontend + Rust)
- [ ] `pnpm tauri build` (desktop packaging)
- [ ] Verify build output in `app/src-tauri/target/release/`

### Task 5: Package portable structure

- [ ] Create `bin/` directory with all artifacts
- [ ] Create `data/` directory (empty, for user data)
- [ ] Create `启动OpenHuman.bat` launcher

### Task 6: Verify

- [ ] Run from batch file, confirm app launches
- [ ] Confirm data written to `data/` not `~/.openhuman`
