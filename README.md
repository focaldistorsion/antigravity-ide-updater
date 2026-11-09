# Antigravity IDE Updater

<p align="center">
  <img src="assets/antigravity-updater.png" width="128" alt="Antigravity IDE Updater Logo" />
</p>

An interactive terminal script that updates (or installs) Google Antigravity IDE on Linux without wiping your settings, extensions, or local agent data.

On Linux, Antigravity IDE ships as a standalone `.tar.gz` archive rather than a system package repository. Updating manually means checking the website, downloading a 200 MB tarball, extracting it, and swapping folders. This script automates that process and puts a launcher on your desktop.

## How it works

When you run the updater, it reads your installed version from `product.json` and checks Google's release API for the latest `linux-x64` or `linux-arm` build. If an update is out, it asks before downloading and asks again before replacing your current installation.

To avoid breaking an open IDE session, the script extracts the new archive into a temporary staging folder and swaps the installation directory (`~/.local/share/antigravity-ide` or `/opt/antigravity-ide`) using `mv`. Your configuration in `~/.config/Antigravity IDE`, extensions in `~/.antigravity-ide`, and agent files in `~/.gemini` live outside the application directory and are never touched.

The terminal UI adapts its colors to both light and dark desktop themes so text stays readable regardless of your terminal background. It only needs standard shell tools (`curl` or `wget`, plus `python3`, `jq`, or basic `grep`/`sed`).

## Install

```bash
git clone https://github.com/focaldistorsion/antigravity-ide-updater.git
cd antigravity-ide-updater
./install.sh
```

`install.sh` copies the script to `~/.local/bin/antigravity-updater`, installs the icon under `~/.local/share/icons`, adds a desktop shortcut to `~/Desktop`, and registers the launcher in your application menu.

## Usage

You can double-click the **Antigravity IDE Updater** icon on your desktop to open it in a terminal window, or run it from the command line:

```bash
antigravity-updater
```

Optional flags:

```bash
antigravity-updater --check-only          # Compare local and online versions, then exit
antigravity-updater --dry-run             # Simulate download and extraction
antigravity-updater --yes                 # Update without confirmation prompts
antigravity-updater --light               # Force light terminal color palette
antigravity-updater --dark                # Force dark terminal color palette
antigravity-updater --install-dir /opt/antigravity-ide
```

## Uninstall

To remove the updater script, icons, and desktop shortcut (while keeping Antigravity IDE installed):

```bash
./uninstall.sh
```
