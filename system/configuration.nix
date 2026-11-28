{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/boot/loader.nix
    ./modules/locale/default.nix
    ./modules/desktop/session.nix
    ./modules/audio/pipewire.nix
    ./modules/users/erop.nix
    ./modules/services/wayland.nix
    ./modules/services/networking.nix
    ./modules/services/printing.nix
    ./modules/services/sddm.nix
  ];

  networking.hostName = "erop";
  system.stateVersion = "26.05";
}
