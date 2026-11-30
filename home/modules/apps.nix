{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    brightnessctl
    cliphist
    cmatrix
    fastfetch
    neovim
    noctalia
    telegram-desktop
    swayidle
    swaynotificationcenter
    awww
    xwayland-satellite
    wl-clipboard
  ];
}
