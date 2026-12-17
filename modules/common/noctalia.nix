{ config, ... }:
let
  bar = {
    order = [ "default" ];
    default = {
      position = "top";
      margin_ends = 0;
      thickness = 35;
      scale = 1.05;
      widget_spacing = 10;
      font_family = "JetBrainsMono NF";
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
        "control-center"
        "session"
      ];
    };
  };

  widget = {
    separator = {
      type = "text";
      text = "|";
    };
    workspaces = {
      show_labels = false;
      hide_when_empty = true;
      scale = 0.9;
    };
    network.show_label = false;
    volume.show_label = false;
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
