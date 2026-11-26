# NixOS Configuration

A modular, flake-based NixOS configuration for a Lenovo IdeaPad Slim 5, plus a
Nix-on-Droid environment for Android/Termux.

## Configurations

| Name | Target | Description |
| --- | --- | --- |
| `alco5hol` | `x86_64-linux` | Lenovo IdeaPad Slim 5 running NixOS |
| `default` | `aarch64-linux` | Nix-on-Droid environment with Home Manager |

## Structure

```text
.
├── flake.nix
├── flake.lock
└── modules/
    ├── hosts/alco5hol/     # Host configuration and hardware settings
    ├── system/             # Core, hardware, networking, power, and services
    ├── desktop/            # Mango, Noctalia, Fcitx5, and fonts
    ├── gui/                # Desktop applications and related settings
    ├── cli/                # Shell, development tools, and CLI applications
    └── droid/              # Nix-on-Droid and its Home Manager configuration
```

The flake uses `flake-parts` and `import-tree` to assemble modules. NixOS
configuration is composed from reusable modules under `modules/`.

## Features

- Mango Wayland compositor with Noctalia shell and greeter.
- Fcitx5 Korean input support.
- Modular system settings for hardware, networking, power, and services.
- CLI environment with Bash, ble.sh, Starship, Neovim, and modern utilities.
- Desktop applications including Steam, Spotify, Zen Browser, LocalSend, and
  Zed.
- Nix-on-Droid environment with Termux packages and Home Manager-managed shell
  configuration.

## Usage

Run commands from the repository root.

### NixOS

Build and activate the `alco5hol` system:

```bash
sudo nixos-rebuild switch --flake .#alco5hol
```

### Nix-on-Droid

Build and activate the Android/Termux configuration:

```bash
nix-on-droid switch --flake .#default
```

### Check flake outputs

Evaluate and check the flake:

```bash
nix flake check
```
