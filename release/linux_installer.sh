#!/bin/bash

# COLORS :
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# KEYWORDS :
ERROR="${RED}[ERROR]:${NC}"
WARNING="${YELLOW}[WARNING]:${NC}"
INFO="${BLUE}[INFO]:${NC}"
SUCCESS="${GREEN}[SUCCESS]${NC}"

launch_message() {

    echo -e "${CYAN}########################################################################${NC}"
    echo -e "${CYAN}#${NC}                   ${GREEN}WELCOME TO RTYPE LINUX INSTALLER${NC}                   ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}                                                                      ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}                        ${BLUE}PROJECT DONE BY:${NC}                              ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @Adam Lesage : https://github.com/AdamLesage              ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @rchevallier1234 : https://github.com/rchevallier1234     ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @BxptisteM : https://github.com/BxptisteM                 ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @mathieu-MZ : https://github.com/mathieu-MZ               ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @Victorhrst : https://github.com/Victorhrst               ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}          - @Klayni : https://github.com/Klayni                       ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}                                                                      ${CYAN}#${NC}"
    echo -e "${CYAN}#${NC}                    ${BLUE}PROJECT DONE FOR:${NC} EPITECH PROJECT                 ${CYAN}#${NC}"
    echo -e "${CYAN}########################################################################${NC}"
    echo ""
}

message() {
    local keyword=$1
    local message=$2

    if [ -z "$keyword" ] || [ -z "$message" ]; then
        echo -e "${ERROR} message() function requires two arguments."
        exit 84
    fi

    echo -e "${keyword} ${message}"
}

progress_bar() {
    local duration=5
    already_done() { for ((done=0; done<$elapsed; done++)); do printf "█"; done }
    remaining() { for ((remain=$elapsed; remain<$duration; remain++)); do printf " "; done }
    percentage() { printf "| %s%%" $(( ($elapsed*100)/$duration )); }

    for ((elapsed=1; elapsed<=$duration; elapsed++))
    do
        already_done; remaining; percentage
        sleep 1
        printf "\r"
    done
    printf "\n"
}

is_package_installed() {
    case "$install_package_manager" in
        "apt")
            dpkg -l | grep -q "$1"  > /dev/null 2>&1
        ;;
        "dnf")
            rpm -q "$1" > /dev/null 2>&1
        ;;
        "yum")
            rpm -q "$1" > /dev/null 2>&1
        ;;
        "pacman")
            pacman -Qs "$1" > /dev/null 2>&1
        ;;
        "apk")
            apk info | grep -q "$1"
        ;;
    esac
}

get_linux_distribution() {
    message "$INFO" "This script will install the required packages for the RType project."
    message "$INFO" "Do you want to continue? (y/n)"
    read -r answer

    if [ "$answer" != "y" ]; then
        message "$WARNING" "Installation aborted, exiting..."
        exit 84
    fi

    message "$INFO" "Detecting distribution..."
    if [ ! -f /etc/os-release ]; then
        message "$ERROR" "Unable to detect distribution (/etc/os-release not found)"
        exit 84
    fi

    . /etc/os-release
    distribution=$ID

    case "$distribution" in
        "debian" | "ubuntu" | "devuan")
            message "$INFO" "Detected distribution: $distribution, use of apt package manager."
            install_package_manager="apt"
        ;;
        "fedora")
            message "$INFO" "Detected distribution: $distribution, use of dnf package manager."
            install_package_manager="dnf"
        ;;
        "centos" | "rhel")
            message "$INFO" "Detected distribution: $distribution, use of yum package manager."
            install_package_manager="yum"
        ;;
        "arch")
            message "$INFO" "Detected distribution: $distribution, use of pacman package manager."
            install_package_manager="pacman"
        ;;
        "alpine")
            message "$INFO" "Detected distribution: $distribution, use of apk package manager."
            install_package_manager="apk"
        ;;
        *)
            message "$ERROR" "Unsupported distribution: $distribution"
            exit 84
        ;;
    esac
}

install_make_cmake() {
    message "$INFO" "Checking if Make and CMake are already installed..."

    if is_package_installed "make" && is_package_installed "cmake"; then
        message "$SUCCESS" "Make and CMake are already installed."
        return 0
    fi

    message "$INFO" "Installing Make and CMake..."
    message "$INFO" "Do you want to continue? (y/n)"
    read -r answer

    if [ "$answer" != "y" ]; then
        message "$WARNING" "Installation aborted, exiting..."
        exit 84
    fi

    message "$INFO" "You may be asked for your password to proceed with the installation."

    case "$install_package_manager" in
        "apt")
            sudo apt update > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to update package lists with apt."
                exit 84
            fi
            sudo apt install -y make cmake > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to install Make and CMake with apt."
                exit 84
            fi
        ;;
        "dnf")
            sudo dnf install -y make cmake > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to install Make and CMake with dnf."
                exit 84
            fi
        ;;
        "yum")
            sudo yum install -y make cmake > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to install Make and CMake with yum."
                exit 84
            fi
        ;;
        "pacman")
            sudo pacman -Syu --noconfirm make cmake > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to install Make and CMake with pacman."
                exit 84
            fi
        ;;
        "apk")
            sudo apk add --no-cache make cmake > /dev/null 2>&1
            if [ $? -ne 0 ]; then
                message "$ERROR" "Failed to install Make and CMake with apk."
                exit 84
            fi
        ;;
    esac

    message "$INFO" "Installation in progress..."
    progress_bar

    message "$SUCCESS" "Make and CMake installed successfully."
}

install_dependencies() {
    message "$INFO" "Installing system dependencies (SFML 2.x, Boost, libconfig++)..."

    case "$install_package_manager" in
        "apt")
            sudo apt-get update && \
            sudo apt-get install -y build-essential cmake pkg-config libboost-all-dev libsfml-dev libconfig++-dev || return 84
        ;;
        "dnf")
            sudo dnf install -y gcc-c++ cmake make pkg-config boost-devel SFML-devel libconfig-devel || return 84
        ;;
        "yum")
            sudo yum install -y gcc-c++ cmake make pkg-config boost-devel SFML-devel libconfig-devel || return 84
        ;;
        "pacman")
            sudo pacman -S --needed --noconfirm base-devel cmake pkgconf boost sfml libconfig || return 84
        ;;
        "apk")
            sudo apk add --no-cache g++ cmake make pkgconf boost-dev sfml-dev libconfig-dev || return 84
        ;;
        *)
            message "$ERROR" "Unsupported package manager: $install_package_manager"
            return 84
        ;;
    esac

    message "$SUCCESS" "Dependencies (SFML, Boost, libconfig++) installed successfully."
}

main () {
    launch_message
    message "$INFO" "Starting installation..."
    get_linux_distribution
    install_make_cmake
    install_dependencies || { message "$ERROR" "Dependency installation failed."; exit 84; }
    message "$INFO" "Building R-Type project..."
    REPO_DIR="${1:-}"
    if [ -z "$REPO_DIR" ]; then
        if [ -f "Makefile" ]; then
            REPO_DIR="."
        elif [ -d "Rtype" ]; then
            REPO_DIR="Rtype"
        elif [ -d "R-Type-epitech" ]; then
            REPO_DIR="R-Type-epitech"
        else
            message "$ERROR" "Project directory not found. Pass it as an argument: $0 <repo_dir>"
            exit 84
        fi
    fi
    cd "$REPO_DIR" || exit 84
    make release || { message "$ERROR" "Project build failed."; exit 84; }
    if [ "$REPO_DIR" != "." ]; then
        ln -sf "$(pwd)/r-type_client" ../r-type_client || exit 84
        ln -sf "$(pwd)/r-type_server" ../r-type_server || exit 84
        cp -r assets ../ || exit 84
        cp -r lib ../ || exit 84
        cp -r config ../ || exit 84
        cd ..
    fi
    message "$SUCCESS" "Installation completed successfully."
}

main "$@"
