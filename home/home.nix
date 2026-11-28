{ config, pkgs, ... }:

{
  imports = [ ./modules ];

  home.username = "erop";
  home.homeDirectory = "/home/erop";
  home.stateVersion = "26.05";
}
