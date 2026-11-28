{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    brightnessctl
    cliphist
    fish
    kitty
    neovim
    swayidle
    swaynotificationcenter
    swww
    wl-clipboard
    yazi
  ];
}
