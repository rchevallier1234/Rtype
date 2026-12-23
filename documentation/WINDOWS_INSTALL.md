# R-Type Project Windows Installation Guide

This guide explains how to install and build **R-Type** on a Windows system using the provided PowerShell installer script [`release/install.ps1`](../release/install.ps1).

## Overview of Installation Process

The installer sets up the tools, libraries, and dependencies needed to build and run **R-Type** using `Chocolatey` and `vcpkg`.

### What the Installer Does

1. **Install Chocolatey**
   - If `Chocolatey` is not already installed, the script installs it automatically.

2. **Install Required Packages**
   - Installs via `Chocolatey`:
     - **Git**
     - **Visual Studio 2022 Community Edition** (C++ desktop development workload, VCTools, CMake support)
     - **Windows SDK** (`10.1`)
     - **Visual Studio Build Tools**
     - **CMake**

3. **Clone `vcpkg` and Install Dependencies**
   - Clones `vcpkg` into `C:\Program Files\vcpkg` and bootstraps it.
   - Installs:
     - **SFML 2.x** (2.5 / 2.6 — not compatible with SFML 3.x)
     - **Boost.Asio**
     - **libconfig**

4. **Compile the Project**
   - Creates a `build` directory and configures the project using `release/CMakeLists.txt` with the `vcpkg` toolchain.
   - Builds in **Release** mode.
   - Moves `r-type_client.exe` and `r-type_server.exe` to the extracted archive root directory.

5. **Library, Asset, and Configuration Handling**
   - Renames and moves the 5 engine DLLs (`RenderingEngine.dll`, `PhysicEngine.dll`, `NetworkEngine.dll`, `GameEngine.dll`, `AudioEngine.dll`) into `lib/` with a `lib` prefix (e.g. `libRenderingEngine.dll`).
   - Moves remaining runtime `.dll` files to the root directory.
   - Copies `assets/`, `lib/`, and `config/` to the root directory.

## Running the Installer

1. Download and extract `r-type_windows_release.zip` from GitHub Releases.
2. Open **PowerShell as Administrator** in the extracted folder.
3. Run:
   ```powershell
   Set-ExecutionPolicy Bypass -Scope Process -Force
   .\install.ps1
   ```
   You can optionally pass the repository directory with `-RepoDir <path>`.

## Directory Structure After Installation

```text
<release-folder>/
├── assets/             # Game assets
├── build/              # Directory generated for compilation
├── config/             # Configuration files
├── lib/                # Shared engine libraries (.dll files)
├── r-type_client.exe   # Client executable
├── r-type_server.exe   # Server executable
└── install.ps1         # Installer script
```

## Notes & Troubleshooting

- **Administrator privileges** are required for Chocolatey, Visual Studio, and installing `vcpkg` under `C:\Program Files\vcpkg`.
- **SFML version**: This project targets the **SFML 2.x** API (`2.5` / `2.6`). Because `vcpkg` tracks the latest port versions by default, verify that SFML 2.x is installed if CMake reports an incompatible SFML 3.x version.
- If a Chocolatey package installation fails, re-run the corresponding `choco install` command manually before retrying `.\install.ps1`.
