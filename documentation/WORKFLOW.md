# WORKFLOW.md - CI/CD Workflow for R-Type Project

## Overview

This document outlines the Continuous Integration and Continuous Deployment (CI/CD) workflow for **R-Type**, defined in [`.github/workflows/main.yml`](../.github/workflows/main.yml).

### Workflow Triggers

The workflow runs on:
- **`pull_request`** targeting the `main` branch.
- **`push`** to the `main` branch.

### Pipeline Diagram

```text
  pull_request / push (main)
     ├── build_linux
     │     ├── Install build dependencies (CMake, Boost, SFML, libconfig++)
     │     ├── Build r-type_client, r-type_server, and 5 engine .so libraries
     │     └── Build r-type_asset_editor
     └── lint (non-blocking)
           └── Check C++ formatting with clang-format (make linter)

  push (main) — after build_linux succeeds
     ├── create_linux_release
     │     └── Package tar.gz and publish via softprops/action-gh-release@v2
     └── create_windows_release
           └── Package zip and publish via softprops/action-gh-release@v2
```

### Job Breakdown

1. **`build_linux`**:
   - **Runs on**: `ubuntu-latest`
   - **Steps**: Installs dependencies with `apt-get`, runs `make` and `make asset_editor`, and verifies that `r-type_client`, `r-type_server`, `r-type_asset_editor`, and the 5 shared engine libraries in `lib/` exist.

2. **`lint`** *(non-blocking: `continue-on-error: true`)*:
   - **Runs on**: `ubuntu-latest`
   - **Steps**: Installs `clang-format` and runs `make linter`.

3. **`create_linux_release`**:
   - **Triggered by**: `push` on `main` (requires `build_linux`).
   - **Runs on**: `ubuntu-latest`
   - **Steps**: Packages the source tree with `linux_installer.sh` and `LINUX_INSTALL.md` into `r-type_linux_release.tar.gz`, then publishes/updates the `linux-release` GitHub Release.

4. **`create_windows_release`**:
   - **Triggered by**: `push` on `main` (requires `build_linux`).
   - **Runs on**: `ubuntu-latest`
   - **Steps**: Packages the source tree with `install.ps1` and `WINDOWS_INSTALL.md` into `r-type_windows_release.zip`, then publishes/updates the `windows-release` GitHub Release.
