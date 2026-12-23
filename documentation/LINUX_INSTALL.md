# R-Type Project Linux Installation Guide

This guide explains how to install and build **R-Type** on a Linux system using `release/linux_installer.sh` and `make release`.

## Project Structure

```text
Rtype/
├── assets/          # Game assets (sprites, audio, fonts, shaders)
├── config/          # libconfig configuration files
├── lib/             # Shared engine libraries (.so)
├── release/         # Release CMake configuration and installer scripts
├── src/
│   ├── client/      # Client source files
│   ├── server/      # Server source files
│   └── shared/      # Shared ECS and networking code
└── Makefile         # Build automation script
```

## Automated Installation (`linux_installer.sh`)

Download the Linux release archive (`r-type_linux_release.tar.gz`) from GitHub Releases, extract it, and run:

```shell
chmod +x linux_installer.sh
./linux_installer.sh
```

### What the Script Does

1. **Detects your Linux distribution** (`debian`/`ubuntu`/`devuan`, `fedora`, `centos`/`rhel`, `arch`, `alpine`).
2. **Checks for `make` and `cmake`** and offers to install them if missing.
3. **Installs system dependencies** directly via your distribution's package manager (`apt`, `dnf`, `yum`, `pacman`, or `apk`):
   - C++ compiler & build tools (`build-essential` / `gcc-c++`, `cmake`, `make`, `pkg-config`)
   - **SFML 2.x** (2.5 / 2.6 — not compatible with SFML 3.x)
   - **Boost** (>= 1.70, including `Boost.Asio`)
   - **libconfig++**
4. **Builds the project** with `make release` (stops immediately on error).
5. **Links and copies runtime files** (`r-type_client`, `r-type_server`, `assets/`, `lib/`, `config/`) into the archive directory.

> You can optionally pass the repository directory as an argument: `./linux_installer.sh <repo_dir>`.

## Manual Release Build

If you already have the dependencies installed, run from the repository root:

```shell
make release
```

- Uses `release/CMakeLists.txt` to compile `r-type_client`, `r-type_server`, and the 5 shared engine libraries in `lib/`.
- Automatically detects `libconfig++` via CMake config (`libconfig::config++` / `libconfig::libconfig++`) or `pkg-config`.
- Uses `VCPKG_ROOT` automatically if it is set and points to a valid `vcpkg.cmake` toolchain file; otherwise builds against system libraries.

> **Note (Ubuntu 26.04+):** Newer distributions may ship **SFML 3.x**, which is incompatible with the SFML 2.x API used by this project. On Linux, build on a distribution providing SFML 2.5/2.6 (such as Ubuntu 24.04 or Fedora 45).
