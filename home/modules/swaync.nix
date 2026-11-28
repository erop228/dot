{ config, pkgs, ... }:

{
  xdg.configFile."swaync/config.json".text = builtins.toJSON {
    "$schema" = "/etc/xdg/swaync/configSchema.json";
    positionX = "right";
    positionY = "top";
    layer = "overlay";
    control-center-layer = "top";
    layer-shell = true;
    cssPriority = "application";
    notification-icon-size = 64;
    timeout = 10;
    timeout-low = 5;
    timeout-critical = 0;
    fit-to-screen = true;
    relative-timestamps = true;
    control-center-width = 500;
    control-center-height = 600;
    notification-window-width = 500;
    keyboard-shortcuts = true;
    transition-time = 200;
    hide-on-clear = false;
    hide-on-action = true;
    text-empty = "No Notifications";
    widgets = [ "inhibitors" "title" "dnd" "notifications" ];
  };

  xdg.configFile."swaync/style.css".text = ''
    @define-color cc-bg rgba(46, 46, 46, 0.7);
    @define-color noti-border-color rgba(255, 255, 255, 0.15);
    @define-color noti-bg rgba(48, 48, 48, 0.8);
    @define-color noti-bg-hover rgba(56, 56, 56, 0.9);
    @define-color noti-bg-focus rgba(68, 68, 68, 0.6);
    @define-color text-color rgb(255, 255, 255);

    .notification-row { outline: none; }
    .notification-row:focus, .notification-row:hover { background: @noti-bg-focus; }
    .notification-row .notification-background { padding: 6px 12px; }

    .notification-row .notification-background .notification {
      border-radius: 12px;
      border: 1px solid @noti-border-color;
      background: @noti-bg;
    }

    .notification-row .notification-background .close-button {
      background: rgba(255, 255, 255, 0.1);
      color: @text-color;
      border: none;
      border-radius: 100%;
      min-width: 24px;
      min-height: 24px;
    }

    #control-center {
      background: @cc-bg;
      border: 1px solid @noti-border-color;
      border-radius: 12px;
    }
  '';
}
