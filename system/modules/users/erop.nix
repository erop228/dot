{ config, pkgs, ... }:

{
  users.users.erop = {
    isNormalUser = true;
    description = "erop";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = [ pkgs.kdePackages.kate ];
  };

  nixpkgs.config.allowUnfree = true;
}
