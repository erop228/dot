{ config, pkgs, ... }:

{
  xdg.dataFile."wallpapers/sky-anime.jpg".source = ../../../assets/wallpapers/sky-anime.jpg;

  xdg.configFile."niri/config.kdl".text = ''
    prefer-no-csd

    environment {
      QT_QPA_PLATFORMTHEME "qt6ct"
    }

    input {
      mod-key "Super"

      keyboard {
        xkb {
          layout "us,ru"
          options "grp:alt_shift_toggle"
        }
        numlock
      }

      touchpad {
        tap
        natural-scroll
        accel-speed 0.5
        accel-profile "adaptive"
        scroll-factor 0.7
        tap-button-map "left-right-middle"
        click-method "clickfinger"
      }

      mouse {
      }

      trackpoint {
      }

      focus-follows-mouse max-scroll-amount="0%"
    }

    output "eDP-1" {
      mode "1920x1080@120.030"
      scale 1
      transform "normal"
      position x=1280 y=0
    }

    layout {
      gaps 10
      center-focused-column "never"

      preset-column-widths {
        proportion 0.33333
        proportion 0.5
        proportion 0.66667
      }

      default-column-width { proportion 0.7; }

      focus-ring {
        width 1.3
        active-color "#79d7c1"
        inactive-color "#505050"
      }

      border {
        width 0.7
        active-color "#79d7c1"
        inactive-color "#505050"
        urgent-color "#ffb4ab"
      }

      shadow {
        softness 30
        spread 5
        offset x=0 y=5
        color "#0007"
      }

      struts {
      }
    }

    spawn-at-startup "noctalia"
    spawn-sh-at-startup "swww-daemon && swww img ~/.local/share/wallpapers/sky-anime.jpg --transition-type fade"
    spawn-sh-at-startup "wl-paste --watch cliphist store &"
    spawn-at-startup "dbus-update-activation-environment" "--systemd" "WAYLAND_DISPLAY" "XDG_CURRENT_DESKTOP"
    spawn-at-startup "xwayland-satellite" ":"
    spawn-at-startup "flatpak" "run" "app.zen_browser.zen"

    xwayland-satellite {
      path "/home/erop/Приложения/xwayland-satellite/target/release/xwayland-satellite"
    }

    hotkey-overlay {
    }

    screenshot-path "~/Pictures/Screenshots/ from %Y-%m-%d %H-%M-%S.png"

    workspace "" {
    }

    workspace "" {
    }

    window-rule {
      match app-id="^YandexMusic"
      open-on-workspace ""
      open-maximized true
    }

    window-rule {
      match app-id="^org.telegram.desktop"
      open-on-workspace ""
      open-maximized true
    }

    window-rule {
      match title="Picture-in-Picture"
      match app-id="^zen$"
      open-floating true
      default-column-width { fixed 640; }
    }

    window-rule {
      geometry-corner-radius 10
      clip-to-geometry true
    }

    binds {
      Mod+Shift+Slash { show-hotkey-overlay; }
      Mod+Return hotkey-overlay-title="Open a Terminal: kitty" { spawn "kitty"; }
      Mod+D { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
      Mod+Escape { spawn "noctalia" "msg" "panel-toggle" "control-center"; }
      Super+Alt+K { spawn "noctalia" "msg" "session" "lock"; }
      Super+Alt+L { spawn "noctalia" "msg" "session" "lock-and-suspend"; }
      Super+V { spawn "noctalia" "msg" "panel-toggle" "clipboard"; }

      XF86AudioRaiseVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.025+"; }
      XF86AudioLowerVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.025-"; }
      XF86AudioMute allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; }
      XF86AudioMicMute allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"; }
      XF86MonBrightnessUp allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "+10%"; }
      XF86MonBrightnessDown allow-when-locked=true { spawn "brightnessctl" "--class=backlight" "set" "10%-"; }

      Mod+Left { focus-column-left; }
      Mod+Down { focus-window-down; }
      Mod+Up { focus-window-up; }
      Mod+Right { focus-column-right; }
      Mod+H { focus-column-left; }
      Mod+J { focus-window-down; }
      Mod+K { focus-window-up; }
      Mod+L { focus-column-right; }

      Mod+Shift+Left { move-column-left; }
      Mod+Shift+Down { move-window-down; }
      Mod+Shift+Up { move-window-up; }
      Mod+Shift+Right { move-column-right; }
      Mod+Shift+H { move-column-left; }
      Mod+Shift+J { move-window-down; }
      Mod+Shift+K { move-window-up; }
      Mod+Shift+L { move-column-right; }

      Mod+Page_Down { focus-workspace-down; }
      Mod+Page_Up { focus-workspace-up; }
      Mod+U { focus-workspace-down; }
      Mod+I { focus-workspace-up; }
      Mod+1 { focus-workspace 1; }
      Mod+2 { focus-workspace 2; }
      Mod+3 { focus-workspace 3; }
      Mod+4 { focus-workspace 4; }
      Mod+5 { focus-workspace 5; }
      Mod+6 { focus-workspace 6; }
      Mod+7 { focus-workspace 7; }
      Mod+8 { focus-workspace 8; }
      Mod+9 { focus-workspace 9; }

      Mod+Shift+1 { move-column-to-workspace 1; }
      Mod+Shift+2 { move-column-to-workspace 2; }
      Mod+Shift+3 { move-column-to-workspace 3; }
      Mod+Shift+4 { move-column-to-workspace 4; }
      Mod+Shift+5 { move-column-to-workspace 5; }
      Mod+Shift+6 { move-column-to-workspace 6; }
      Mod+Shift+7 { move-column-to-workspace 7; }
      Mod+Shift+8 { move-column-to-workspace 8; }
      Mod+Shift+9 { move-column-to-workspace 9; }

      Mod+BracketLeft { consume-or-expel-window-left; }
      Mod+BracketRight { consume-or-expel-window-right; }
      Mod+Comma { consume-window-into-column; }
      Mod+Period { expel-window-from-column; }

      Mod+R { switch-preset-column-width; }
      Mod+Shift+R { switch-preset-window-height; }
      Mod+Ctrl+R { reset-window-height; }
      Mod+M { maximize-column; }
      Mod+Shift+F { fullscreen-window; }
      Mod+C { center-column; }
      Mod+Minus { set-column-width "-10%"; }
      Mod+Equal { set-column-width "+10%"; }
      Mod+Shift+Minus { set-window-height "-10%"; }
      Mod+Shift+Equal { set-window-height "+10%"; }

      Mod+T { toggle-window-floating; }
      Mod+Shift+V { switch-focus-between-floating-and-tiling; }
      Mod+W { toggle-column-tabbed-display; }
      Mod+Space { switch-layout "next"; }
      Mod+Shift+Space { switch-layout "prev"; }

      Mod+Shift+S { screenshot; }
      Ctrl+Print { screenshot-screen; }
      Alt+Print { screenshot-window; }
      Mod+Ctrl+Shift+Q { quit; }
      Ctrl+Alt+Delete { quit; }
      Mod+Shift+P { power-off-monitors; }
    }

    include "noctalia.kdl"
  '';

  xdg.configFile."niri/noctalia.kdl".text = ''
    layout {
      focus-ring {
        active-color "#79d7c1"
        inactive-color "#101413"
        urgent-color "#ffb4ab"
      }

      border {
        active-color "#79d7c1"
        inactive-color "#101413"
        urgent-color "#ffb4ab"
      }

      shadow {
        color "#00000070"
      }

      tab-indicator {
        active-color "#79d7c1"
        inactive-color "#18856c"
        urgent-color "#ffb4ab"
      }

      insert-hint {
        color "#79d7c180"
      }
    }

    recent-windows {
      highlight {
        active-color "#79d7c1"
        urgent-color "#ffb4ab"
      }
    }
  '';
}
