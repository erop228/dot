# NixOS dotfiles

Персональная конфигурация NixOS: Niri, Kitty, Noctalia и набор пользовательских приложений через Home Manager.

## Структура

```text
.
├── flake.nix
├── assets/
│   └── wallpapers/
├── configs/
│   ├── kitty/
│   ├── niri/
│   ├── noctalia/
│   ├── superfile/
│   ├── swaync/
│   └── yazi/
├── system/
│   ├── configuration.nix
│   ├── hardware-configuration.nix
│   └── modules/
│       ├── audio/
│       ├── boot/
│       ├── desktop/
│       ├── locale/
│       ├── services/
│       └── users/
└── home/
    ├── home.nix
    └── modules/
        ├── default.nix
        ├── apps.nix
        ├── git.nix
        ├── kitty.nix
        ├── niri.nix
        ├── noctalia.nix
        ├── shell.nix
        ├── superfile.nix
        ├── swaync.nix
        ├── vscode.nix
        ├── yazi.nix
        └── zen-browser.nix
```

## Требования

- NixOS с включенными Flakes и командой `nix`
- Пользователь `erop`
- Имя хоста `erop`
- Разметка и UUID в `system/hardware-configuration.nix`, полученные от этой машины

## Установка

Из директории репозитория:

```sh
sudo nixos-rebuild switch --flake .#erop
```

Для проверки конфигурации без применения:

```sh
nix flake check
nixos-rebuild build --flake .#erop
```

## Обновление

```sh
nix flake update
sudo nixos-rebuild switch --flake .#erop
```

Перед переносом конфигурации на другую машину обновите имя пользователя, hostname, локаль и аппаратную конфигурацию в [flake.nix](flake.nix), [system/configuration.nix](system/configuration.nix) и [system/hardware-configuration.nix](system/hardware-configuration.nix).
 