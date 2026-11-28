{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    brightnessctl
    cliphist
    fish
    kitty
    neovim
    noctalia
    swayidle
    swaynotificationcenter
    swww
    wl-clipboard
    yazi
  ];
}
