{ config, pkgs, ... }:

{
  imports = [
    ./modules/terminal/git.nix
    ./modules/terminal/shell.nix
    ./modules/terminal/superfile.nix
    ./modules/terminal/yazi.nix
    ./modules/desktop/kitty.nix
    ./modules/desktop/niri.nix
    ./modules/desktop/noctalia.nix
    ./modules/desktop/swaync.nix
    ./modules/services/apps.nix
  ];

  home.username = "erop";
  home.homeDirectory = "/home/erop";
  home.stateVersion = "26.05";
}
