{ config, ... }:
let
  scale = 1.05;

  bar = {
    order = [ "default" ];
    default = {
      position = "top";
      margin_ends = 0;
      radius = 0;
      thickness = builtins.floor (34 * scale);
      inherit scale;
      widget_spacing = 10;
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
      pill_scale = 0.875;
    };
    network.show_label = false;
    volume.show_label = false;
    clock.format = "{:%b %d  %-I:%M %p}";
    weather = {
      show_temperature = true;
      show_condition = false;
    };
  };

  location.auto_locate = true;

  weather = {
    enabled = true;
    unit = "metric";
  };
in
{
  xdg.configFile."noctalia/palettes/${config.palette.name}.json".source = config.paletteFile;

  programs.noctalia = {
    enable = true;
    settings = {
      inherit
        bar
        widget
        location
        weather
        ;

      shell.font_family = config.font;

      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = config.palette.name;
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
