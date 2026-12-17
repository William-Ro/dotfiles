{ config, lib, ... }:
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
      center = [ "clock" ];
      end = [
        "tray"
        "notifications"
        "volume"
        "session"
      ];
    };
  };

  widget = {
    workspaces = {
      show_labels = false;
      hide_when_empty = true;
      pill_scale = 0.875;
    };
    network.show_label = false;
    volume.show_label = false;
    clock.format = "{:%b %d  %-I:%M %p}";
  };

  monitors = {
    DP-3 = {
      width = 2560;
      height = 1440;
    };
    eDP-1 = {
      width = 1920;
      height = 1080;
    };
  };

  clockScale = 4.0;
  loginY = size: size.height / 2.0 + 60.0;

  lockscreen_widgets = {
    enabled = true;
    schema_version = 2;
    widget_order = lib.attrNames lockscreenWidgets;
    widget = lockscreenWidgets;
  };

  lockscreenWidgets = lib.concatMapAttrs (output: size: {
    "lockscreen-login-box@${output}" = {
      type = "login_box";
      inherit output;
      cx = size.width / 2.0;
      cy = loginY size;
      settings = {
        layout = "compact";
        show_unlock_hint = false;
        background_opacity = 0.0;
      };
    };
    "clock@${output}" = {
      type = "clock";
      inherit output;
      cx = size.width / 2.0;
      cy = loginY size - (55.0 + 18.0 * clockScale);
      box_width = 120.0 * clockScale;
      box_height = 40.0 * clockScale;
      settings = {
        format = "{:%H:%M}";
        background = false;
      };
    };
  }) monitors;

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
        lockscreen_widgets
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

      lockscreen.transition = [ "fade" ];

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
