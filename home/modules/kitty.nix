{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "Fira Code";
      size = 12;
    };
    shellIntegration.enableFishIntegration = true;
    settings = {
      bold_font = "FiraCode-Bold";
      italic_font = "FiraCode-Italic";
      background_opacity = "1.0";
      cursor_shape = "beam";
      cursor_blink_interval = "0.5";
      enable_audio_bell = false;
      remember_window_size = false;
      initial_window_width = "90c";
      initial_window_height = "28c";
      confirm_os_window_close = 0;
      shell = "fish";
    };
    extraConfig = ''
      include current-theme.conf
    '';
  };

  xdg.configFile."kitty/current-theme.conf".text = ''
    color0 #3e4945
    color1 #ffb4ab
    color2 #79d7c1
    color3 #aacec3
    color4 #d0bcff
    color5 #79d7c1
    color6 #aacec3
    color7 #dfe3e0
    color8 #87938f
    color9 #ffb4ab
    color10 #79d7c1
    color11 #aacec3
    color12 #d0bcff
    color13 #79d7c1
    color14 #aacec3
    color15 #dfe3e0

    cursor                #dfe3e0
    cursor_text_color     #101413
    background            #101413
    foreground            #dfe3e0
    selection_foreground  #bdc9c4
    selection_background  #3e4945
    active_border_color   #79d7c1
    inactive_border_color #1c211f
    url_color             #79d7c1

    active_tab_foreground   #00382e
    active_tab_background   #79d7c1
    inactive_tab_foreground #bdc9c4
    inactive_tab_background #1c211f
  '';
}
