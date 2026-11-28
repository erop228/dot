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
    wl-clipboard
    yazi
  ];
}
