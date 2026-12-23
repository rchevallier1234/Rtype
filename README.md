<p align="center">
  <img src="assets/rtypelogo.png" alt="R-Type Logo" width="380">
</p>

<h1 align="center">R-Type</h1>

<p align="center">
  A multiplayer C++17 reproduction of the classic shoot-'em-up <a href="https://en.wikipedia.org/wiki/R-Type">R-Type</a>, built as a 3rd-year Epitech project.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/C%2B%2B-17-00599C?logo=cplusplus&logoColor=white" alt="C++17">
  <img src="https://img.shields.io/badge/CMake-%E2%89%A53.10-064F8C?logo=cmake&logoColor=white" alt="CMake">
  <img src="https://img.shields.io/badge/SFML-2.5-8CC445?logo=sfml&logoColor=white" alt="SFML 2.5">
  <img src="https://img.shields.io/badge/Boost.Asio-%E2%89%A51.70-blue" alt="Boost.Asio">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="MIT License">
</p>

---

## Features

- **Custom ECS Architecture**: Entity-Component-System shared between client and server (`Registry`, sparse arrays, components, and systems).
- **Multiplayer Client/Server over UDP**: Authoritative server using Boost.Asio and a custom binary protocol (`documentation/PROTOCOL.md`).
- **Modular Engine Architecture**: 5 dynamically loaded shared libraries (`.so` / `.dll`) coordinated via the **Mediator** pattern (`NetworkEngine`, `GameEngine`, `RenderingEngine`, `PhysicEngine`, `AudioEngine`).
- **5 Playable Levels & Boss Fight**: Parallax backgrounds, enemy waves, and a boss encounter (`config/scenes/Level_1.cfg` to `Level_5.cfg`).
- **Power-Ups & Bonuses**: Collectible bonuses including shield, beam, boost, clone, machinegun, and rocket upgrades.
- **Built-in Scene & Level Editor (`r-type_asset_editor`)**: Graphical tool with undo/redo command history to create, edit, load, and save scene `.cfg` files.
- **Accessibility Options**: Real-time GLSL colorblind shaders (`Protanopia`, `Deuteranopia`, `Tritanopia`, `Achromatopsia`) and configurable subtitles.
- **In-Game Debug Console (`F8`)**: Runtime commands to spawn/delete entities, create waves, toggle god mode, adjust shoot speed, teleport, and set lives.
- **Offline Mode & Multi-Game Config**: Toggle between online and offline play from the launcher, with configuration support for both `R-Type` and a `Platformer` mode (`config/R-Type/`, `config/Platformer/`).

## Architecture

```text
.
├── assets/          # Sprites, backgrounds, audio, fonts, and GLSL shaders
├── config/          # libconfig files (keys, players, scores, protocol, games, scenes)
├── documentation/   # Technical, protocol, console, level, and install guides
├── lib/             # Runtime destination for dynamically loaded engine libraries
├── release/         # Platform installers and release CMake configuration
├── src/
│   ├── asset_editor/  # Standalone scene/level editor (r-type_asset_editor)
│   ├── client/        # Client launcher, Mediator, and 5 dynamic engines
│   ├── server/        # Authoritative UDP server and game logic
│   └── shared/        # ECS (registry, sparse_array, components, systems) & networking
└── tests/           # Unit tests
```

## Prerequisites

- **C++17** compatible compiler (`g++` / `clang++` / MSVC)
- **CMake** >= 3.10
- **SFML** 2.x (2.5 / 2.6: `system`, `window`, `graphics`, `network`, `audio` — not compatible with SFML 3.x)
- **Boost** >= 1.70 (including `Boost.Asio`)
- **libconfig++**
- **Doxygen** *(optional, to generate API documentation with `make doc`)*

### Quick Dependency Installation (Linux)

**Ubuntu / Debian:**

```shell
sudo apt-get update
sudo apt-get install -y build-essential cmake libboost-all-dev libsfml-dev libconfig++-dev
```

**Fedora:**

```shell
sudo dnf install -y gcc-c++ cmake boost-devel SFML-devel libconfig-devel
```

## Installing / Building

### Development Mode

Clone the repository and build with the `Makefile`:

```shell
git clone https://github.com/rchevallier1234/Rtype.git
cd Rtype
make
```

This compiles and places:
- `r-type_server` and `r-type_client` at the repository root
- `libNetworkEngine.so`, `libGameEngine.so`, `libRenderingEngine.so`, `libPhysicEngine.so`, and `libAudioEngine.so` in `lib/`

To build the standalone scene/level editor (`r-type_asset_editor` at the repository root):

```shell
make asset_editor
```

To generate the Doxygen documentation locally (requires Doxygen):

```shell
make doc
```

Then open `./docs/html/index.html` in your browser.

### Production Mode (Releases)

Download the latest release package from the [Releases](https://github.com/rchevallier1234/Rtype/releases) page:

**Linux:**
1. Download the Linux release archive.
2. Make the installer executable:
   ```shell
   chmod +x linux_installer.sh
   ```
3. Run the installer:
   ```shell
   ./linux_installer.sh
   ```

For more details, see [Linux Installation Guide](documentation/LINUX_INSTALL.md).

**Windows:**
1. Download and extract the Windows release archive (`r-type_windows_release.zip`).
2. Open PowerShell as Administrator in the extracted folder.
3. Run the installer script:
   ```powershell
   Set-ExecutionPolicy Bypass -Scope Process -Force
   .\install.ps1
   ```
4. Follow the prompts to install the required dependencies and compile the project.

For more details, see [Windows Installation Guide](documentation/WINDOWS_INSTALL.md).

## Usage

Run the executables from the repository root so relative paths to `assets/`, `config/`, and `lib/` resolve correctly.

### Start the Server

```shell
./r-type_server
```

A configuration window prompts for the UDP **port** (e.g., `5000`) and server **frequency** in Hz (e.g., `60`).

### Start the Client

```shell
./r-type_client
# or pre-fill the host and port:
./r-type_client <host> <port>
```

The connection window lets you confirm the server address/port, choose the game (`R-Type` or `Platformer`), and toggle **Online / Offline** mode.

### Start the Asset Editor

```shell
./r-type_asset_editor
```

## Controls

Default bindings are defined in [`config/key.cfg`](config/key.cfg) and can be customized from the in-game Settings menu:

| Action | Default Key |
| --- | --- |
| Move Up / Down | `Z` / `S` |
| Move Left / Right | `Q` / `D` |
| Shoot | `X` |
| Settings Menu | `ESCAPE` |
| Debug Console | `F8` |

## Documentation

| Document | Description |
| --- | --- |
| [Protocol](documentation/PROTOCOL.md) | Binary UDP protocol specification and opcodes |
| [Game Configuration](documentation/GAMECONFIG.md) | How to configure games, backgrounds, sounds, and levels |
| [Level Configuration](documentation/LEVEL.md) | Scene/level `.cfg` format and entity definitions |
| [Console](documentation/CONSOLE.md) | Reference of `F8` debug console commands |
| [Technical Comparative Study](documentation/TECHNICAL_COMPARATIVE_STUDY.md) | Technology choices and trade-off analysis |
| [Workflow](documentation/WORKFLOW.md) | CI/CD pipeline overview |
| [Linux Installation](documentation/LINUX_INSTALL.md) | Detailed Linux setup guide |
| [Windows Installation](documentation/WINDOWS_INSTALL.md) | Detailed Windows setup guide |
| [Contributing](CONTRIBUTING.md) | Commit conventions and code formatting guidelines |

## Contributing

Contributions are welcome! Please fork the repository, create a feature branch, and open a pull request.

See [CONTRIBUTING.md](CONTRIBUTING.md) for coding style and commit guidelines. Useful `Makefile` helpers:
- `make linter`: Check C++ formatting with `clang-format`
- `make format`: Auto-format C++ sources with `clang-format`
- `make clean` / `make fclean` / `make re`: Clean and rebuild artifacts

## Authors

- [@AdamLesage](https://github.com/AdamLesage)
- [@rchevallier1234](https://github.com/rchevallier1234)
- [@BxptisteM](https://github.com/BxptisteM)
- [@mathieu-MZ](https://github.com/mathieu-MZ)
- [@Victorhrst](https://github.com/Victorhrst)
- [@Klayni](https://github.com/Klayni)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
