#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "=========================================="
echo "      ModXStore Injector Installer        "
echo "=========================================="

echo "[*] Step 1: Installing required packages..."
pkg update -y
pkg install -y curl

WORK_DIR="/storage/emulated/0/CodeCompilerPrograming"
REPO_URL="https://mdmotiurrahmantop10tech-ux.github.io/modxtools-repo"

echo "[*] Step 2: Creating User Workspace at $WORK_DIR..."
mkdir -p "$WORK_DIR"

echo "[*] Step 3: Downloading user-editable files (Open Source)..."
mkdir -p "$PREFIX/etc/apt/sources.list.d"
echo "deb [trusted=yes] $REPO_URL stable main" > "$PREFIX/etc/apt/sources.list.d/modxtools.list"

pkg update -y
pkg install -y modxtools

echo "[*] Step 4: Extracting assets..."
DATA_DIR="$PREFIX/share/modxtools"
mkdir -p "$WORK_DIR/assets"

for file in control.dex dialog.dex instructions.txt; do
    if [ ! -f "$WORK_DIR/$file" ]; then
        cp "$DATA_DIR/$file" "$WORK_DIR/$file"
    fi
done

cp -rn "$DATA_DIR/assets/." "$WORK_DIR/assets/" 2>/dev/null || true

echo "[*] Step 5: Downloading secure core engine (.pyc)..."
if [ ! -f "$PREFIX/lib/modxtool/inject.pyc" ]; then
    echo "[!] Core engine not found!"
    exit 1
fi

echo "[*] Step 6: Setting up 'modxtool' shortcut command..."
if ! command -v modxtool >/dev/null 2>&1; then
    echo "[!] modxtool command not found!"
    exit 1
fi

echo "=========================================="
echo "  [+] Installation Successful!            "
echo "                                          "
echo "  [i] How to use:                         "
echo "      1. Put your APK in the folder:      "
echo "         /storage/emulated/0/CodeCompilerPrograming/"
echo "      2. Type 'modxtool' in Termux.       "
echo "      3. Get output in MT2/apks folder.   "
echo "                                          "
echo "  [i] How to customize:                   "
echo "      Edit control.dex, dialog.dex,       "
echo "      instructions.txt and assets inside "
echo "      the CodeCompilerPrograming folder.  "
echo "=========================================="
