{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    brightnessctl
    cliphist
    neovim
    noctalia
    swayidle
    swaynotificationcenter
    awww
    xwayland-satellite
    wl-clipboard
  ];
}
