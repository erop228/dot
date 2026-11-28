{ config, pkgs, ... }:

{
  services.xserver.enable = false;
  programs.niri.enable = true;

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
    pkgs.xdg-desktop-portal-wlr
  ];

  security.polkit.enable = true;
}
