{ config, ... }:
let
  bar = {
    order = [ "default" ];
    default = {
      position = "top";
      start = [ "workspaces" ];
      center = [
        "weather"
        "separator"
        "clock"
      ];
      end = [
        "tray"
        "notifications"
        "battery"
        "network"
        "volume"
        "session"
      ];
    };
  };

  widget = {
    separator = {
      type = "text";
      text = "|";
    };
    clock.format = "{:%b %d  %-I:%M %p}";
    weather = {
      show_temperature = true;
      show_condition = true;
    };
  };

  location.auto_locate = true;

  weather = {
    enabled = true;
    unit = "metric";
  };
in
{
  programs.noctalia = {
    enable = true;
    settings = {
      inherit
        bar
        widget
        location
        weather
        ;

      shell.font = config.font;

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = config.theme;
      };

      wallpaper = {
        enabled = true;
        default.path = config.wallpaper;
      };

      idle.behavior = {
        lock = {
          timeout = 900;
          action = "lock";
        };
        suspend = {
          timeout = 1800;
          action = "lock_and_suspend";
        };
      };
    };
  };
}
