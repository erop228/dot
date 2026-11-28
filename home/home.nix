{ config, pkgs, ... }:

{
  imports = [
    ./modules/git.nix
    ./modules/shell.nix
    ./modules/apps.nix
    ./modules/kitty.nix
    ./modules/niri.nix
    ./modules/noctalia.nix
    ./modules/superfile.nix
    ./modules/swaync.nix
    ./modules/yazi.nix
  ];

  home.username = "erop";
  home.homeDirectory = "/home/erop";
  home.stateVersion = "26.05";
}
