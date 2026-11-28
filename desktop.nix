{ config, pkgs, ... }:

{
  # Здесь можно добавить общие настройки рабочего стола
  # Например, шрифты, курсоры, переменные окружения
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Wayland для Electron
    MOZ_ENABLE_WAYLAND = "1"; # Wayland для Firefox
  };

  # Шрифты
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    dejavu_fonts
  ];
}
