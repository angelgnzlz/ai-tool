# Changelog

## v1.2.1

- Fix a spurious `tmp_dir: unbound variable` error printed after a successful
  `--update` (the cleanup trap outlived the function and fired a second time).

## v1.2.0

- Add an "Install AppImage" entry to the Folio file manager's right-click menu
  (Omarchy) via `--install-context-menu` / `--remove-context-menu`.
- New `-y|--yes` flag for non-interactive installs (used by the context menu).
- `install.sh` asks whether to add the Folio context menu entry.

## v1.1.0

- Detect the running distribution and offer to install FUSE with the right
  package manager (`fuse2` on Arch/Omarchy, `libfuse2` on Debian/Ubuntu,
  `fuse`/`fuse-libs` on Fedora, `libfuse2` on openSUSE).
- Install icons into the `hicolor` theme so they show correctly on GNOME, KDE,
  XFCE and other icon-theme-aware desktops.
- Read `Categories` from the bundled `.desktop` for correct menu placement.
- Refresh the menu and icon cache with `update-desktop-database`,
  `gtk-update-icon-cache` and `kbuildsycoca` after install/uninstall.
- Strip the `aarch64` architecture suffix from file names (Snapdragon / ARM).
- New `install.sh` that detects an existing install, shows this changelog and
  offers to update; `--update` shows the changelog too.

## v1.0.0

- Initial release.
