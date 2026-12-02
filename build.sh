#!/bin/bash
set -e

MAGENTA='\033[1;95m'
GREEN='\033[1;32m'
RST='\033[0m'

case "$(uname -s)" in
    Linux) PACKAGE_PLATFORM="Linux" ;;
    Darwin) PACKAGE_PLATFORM="macOS" ;;
    *)
        echo "This build script supports Linux and macOS."
        exit 1
        ;;
esac

echo -e "\n${MAGENTA}=== installing PyInstaller ... ===${RST}\n"
uv sync
uv pip install --python .venv/bin/python "pyinstaller==6.22.3"

echo -e "\n${MAGENTA}=== building the executable ... ===${RST}\n"
.venv/bin/pyinstaller \
    --noconfirm \
    --clean \
    --onedir \
    --name Pacman-42 \
	--icon "assets/icon.png" \
    --paths . \
    --add-data "assets:assets" \
    src/__main__.py

echo -e "\n${GREEN}╭───────────────────────────────────────────────────╮"
echo -e "│   ✔ Pacman-42 has been successfully compiled !    │"
echo -e "╰───────────────────────────────────────────────────╯${RST}\n"

echo -e "\n${MAGENT}=== Copying package files ... ===${RST}\n"

cp .packaging/INSTRUCTIONS.txt dist/Pacman-42/

rm -f "dist/Pacman-42-${PACKAGE_PLATFORM}.zip"
cd dist && zip -r -y "Pacman-42-${PACKAGE_PLATFORM}.zip" Pacman-42/

echo -e "\n${GREEN}╭─────────────────────────────────────────────────────────╮"
echo -e "│    ✔ The complete procedure involves the zip archive    │"
echo -e "│              located in the {dist} folder.              │"
echo -e "╰─────────────────────────────────────────────────────────╯${RST}\n"

