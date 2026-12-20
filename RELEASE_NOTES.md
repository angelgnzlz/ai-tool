## v1.2.1

- Fix a spurious `tmp_dir: unbound variable` error printed after a successful
  `--update` (the cleanup trap outlived the function and fired a second time).

## v1.2.0

- Add an "Install AppImage" entry to the Folio file manager's right-click menu
  (Omarchy) via `--install-context-menu` / `--remove-context-menu`.
- New `-y|--yes` flag for non-interactive installs (used by the context menu).
- `install.sh` asks whether to add the Folio context menu entry.

## v1.1.0

Detects the running distribution and installs FUSE with the right package
manager when it is missing.

## Changes

- Detect the distribution from `/etc/os-release` (`ID`, `ID_LIKE`,
  `PRETTY_NAME`) at startup.
- When an AppImage cannot be extracted because FUSE is missing, offer to
  install the correct package for the detected distro (with confirmation and
  `sudo`): `fuse2` on Arch/Omarchy, `libfuse2` on Debian/Ubuntu,
  `fuse fuse-libs` on Fedora, `libfuse2` on openSUSE. The exact command is
  always shown before running it.
- Show the detected system (distro + architecture) on install.
- Also strip the `aarch64` architecture suffix from file names (Snapdragon /
  ARM images).
- Install icons into the `hicolor` theme and reference them by name, so they
  display correctly on GNOME, KDE, XFCE and other icon-theme-aware desktops
  (absolute-path icons are ignored by some of them).
- Read `Categories` from the bundled `.desktop` for correct menu placement.
- Refresh the menu and icon cache with the tools available on the system
  (`update-desktop-database`, `gtk-update-icon-cache`, `kbuildsycoca5/6`).
- New `install.sh` that detects an existing install, shows the changelog and
  offers to update; `--update` shows the changelog too.

## Initial Release

First public release of `ai-tool`, a small Bash utility to install, list and
uninstall AppImages in the user's home directory, with automatic icon
extraction and GNOME menu integration.

## Features

- Install AppImages into `~/.local/bin` without `sudo`.
- Copy the AppImage (the original file is preserved).
- Check runtime dependencies before installing: verifies that the AppImage can
  be extracted (FUSE) and that its main binary has all shared libraries
  available. If something is missing, shows the install hints for your
  distribution and asks whether to continue.
- Detect the application version from `X-AppImage-Version` in the bundled
  `.desktop` file, or by running the AppImage with `--version` under a timeout.
- Extract the original icon from the AppImage via `--appimage-extract`.
- Auto-detect `StartupWMClass` from the `.desktop` file bundled inside the
  AppImage, with an optional third argument to override it.
- Generate the `.desktop` entry in `~/.local/share/applications`.
- List and uninstall AppImages installed with the tool itself.
- Secure self-update via `--update`, with SHA256 checksum verification.
- Works on `x86_64` and `arm64` (the script is architecture-independent).

## Installation

```bash
git clone https://github.com/angelgnzlz/ai-tool.git
cd ai-tool
install -Dm755 ai-tool ~/.local/bin/ai-tool
```

Make sure `~/.local/bin` is in your `$PATH`:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

## Usage

```bash
ai-tool --help
ai-tool -i ~/Downloads/Obsidian-1.14.5-arm64.AppImage "Obsidian"
ai-tool --list
ai-tool -u Obsidian
ai-tool --update
```

If the GNOME dock shows a generic icon or the window's internal name, pass the
`WM_CLASS` explicitly as the third argument:

```bash
ai-tool -i ~/Downloads/Obsidian-1.14.5-arm64.AppImage "Obsidian" "md.obsidian.Obsidian"
```

## Requirements

- `bash` >= 4.0
- `coreutils`, `findutils`, `sed`, `grep`, `awk`
- FUSE (`libfuse2` on Debian/Ubuntu, `fuse`/`fuse-libs` on Fedora,
  `fuse2` on Arch) to run AppImages
- `update-desktop-database` (optional, recommended; package `desktop-file-utils`)
- `curl` and `sha256sum` (only required for `--update`)

## Full Changelog

https://github.com/angelgnzlz/ai-tool/commits/v1.0.0