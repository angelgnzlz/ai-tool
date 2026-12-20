#!/usr/bin/env bash
#
# install.sh - Install or update ai-tool into the user's home directory.
#
# Run it from a checkout of the repository:
#   ./install.sh
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="${SCRIPT_DIR}/ai-tool"
CHANGELOG="${SCRIPT_DIR}/CHANGELOG.md"
DEST_DIR="${HOME}/.local/bin"
DEST="${DEST_DIR}/ai-tool"

[ -f "${SRC}" ] || { echo "error: ai-tool not found next to install.sh" >&2; exit 1; }

# Read the version without executing the script (grep the constant).
NEW_VERSION="$(grep -m1 '^readonly SCRIPT_VERSION=' "${SRC}" | sed -E 's/.*="([^"]+)".*/\1/')"

show_changelog() {
    [ -f "${CHANGELOG}" ] || return 0
    awk 'BEGIN{s=0} /^## /{if(s) exit; s=1} s{print}' "${CHANGELOG}"
}

if [ -x "${DEST}" ]; then
    OLD_VERSION="$(grep -m1 '^readonly SCRIPT_VERSION=' "${DEST}" | sed -E 's/.*="([^"]+)".*/\1/' || true)"
    if [ "${OLD_VERSION}" = "${NEW_VERSION}" ]; then
        echo "ai-tool ${NEW_VERSION} is already installed and up to date."
        exit 0
    fi

    echo "Installed version: ${OLD_VERSION:-unknown}"
    echo "Available version: ${NEW_VERSION}"
    echo
    echo "Changelog:"
    show_changelog
    echo
    printf "Update ai-tool to ${NEW_VERSION}? [y/N] "
    read -r answer
    case "${answer}" in
        [yY]|[yY][eE][sS]) ;;
        *) echo "Update cancelled."; exit 0 ;;
    esac
else
    echo "Installing ai-tool ${NEW_VERSION}..."
fi

mkdir -p "${DEST_DIR}"
install -Dm755 "${SRC}" "${DEST}"
echo "ai-tool ${NEW_VERSION} installed to ${DEST}"

case ":${PATH}:" in
    *":${DEST_DIR}:"*) ;;
    *) echo "warning: ${DEST_DIR} is not in your PATH. Add: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac

# Omarchy's file manager (Folio) can add an "Install AppImage" right-click entry.
if command -v folio >/dev/null 2>&1; then
    echo
    printf "Add an \"Install AppImage\" entry to Folio's right-click menu? [y/N] "
    read -r answer
    case "${answer}" in
        [yY]|[yY][eE][sS]) "${DEST}" --install-context-menu ;;
        *) echo "Skipped. You can add it later with: ai-tool --install-context-menu" ;;
    esac
fi
