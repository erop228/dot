{ config, pkgs, ... }:

{
  # NetworkManager уже включён в configuration.nix
  # Здесь можно добавить дополнительные настройки сети
  networking.firewall.enable = true;
}
