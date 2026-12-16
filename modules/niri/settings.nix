{ pkgs, ... }:
{
  wayland.windowManager.niri = {
    enable = true;
    portalPackage = null;

    settings = {
      prefer-no-csd = { };

      input = {
        keyboard.xkb.layout = "us";

        touchpad = {
          tap = { };
          natural-scroll = false;
        };

        mouse.natural-scroll = false;
      };

      layout = {
        gaps = 8;
        background-color = "#282828";

        focus-ring = {
          width = 2;
          active-color = "#d65d0e";
          inactive-color = "#3c3836";
        };
      };

      screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

      spawn-sh-at-startup = "${pkgs.wl-clipboard}/bin/wl-paste --watch ${pkgs.cliphist}/bin/cliphist store";

      binds = {
        "Alt+Return".spawn = "${pkgs.alacritty}/bin/alacritty";

        "Alt+Q" = {
          _props.repeat = false;
          close-window = { };
        };

        "Alt+Space".toggle-overview = { };

        "Alt+D".spawn = "${pkgs.fuzzel}/bin/fuzzel";

        "Alt+V".spawn-sh =
          "${pkgs.cliphist}/bin/cliphist list | ${pkgs.fuzzel}/bin/fuzzel --dmenu | ${pkgs.cliphist}/bin/cliphist decode | ${pkgs.wl-clipboard}/bin/wl-copy";

        "Alt+L".spawn = "${pkgs.swaylock}/bin/swaylock";

        "Alt+Shift+S".screenshot = { };

        "Alt+1".focus-workspace = 1;
        "Alt+2".focus-workspace = 2;
        "Alt+3".focus-workspace = 3;
        "Alt+4".focus-workspace = 4;
        "Alt+5".focus-workspace = 5;
        "Alt+6".focus-workspace = 6;
        "Alt+7".focus-workspace = 7;
        "Alt+8".focus-workspace = 8;
        "Alt+9".focus-workspace = 9;

        "Alt+Shift+1".move-window-to-workspace = 1;
        "Alt+Shift+2".move-window-to-workspace = 2;
        "Alt+Shift+3".move-window-to-workspace = 3;
        "Alt+Shift+4".move-window-to-workspace = 4;
        "Alt+Shift+5".move-window-to-workspace = 5;
        "Alt+Shift+6".move-window-to-workspace = 6;
        "Alt+Shift+7".move-window-to-workspace = 7;
        "Alt+Shift+8".move-window-to-workspace = 8;
        "Alt+Shift+9".move-window-to-workspace = 9;

        "Alt+Left".focus-column-left = { };
        "Alt+Right".focus-column-right = { };
        "Alt+Up".maximize-window-to-edges = { };
        "Alt+Down".maximize-window-to-edges = { };

        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        };

        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        };

        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        };

        "XF86MonBrightnessUp" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.brightnessctl}/bin/brightnessctl"
            "--class=backlight"
            "set"
            "+10%"
          ];
        };

        "XF86MonBrightnessDown" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.brightnessctl}/bin/brightnessctl"
            "--class=backlight"
            "set"
            "10%-"
          ];
        };

        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.playerctl}/bin/playerctl"
            "play-pause"
          ];
        };

        "XF86AudioPause" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.playerctl}/bin/playerctl"
            "play-pause"
          ];
        };

        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.playerctl}/bin/playerctl"
            "stop"
          ];
        };

        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.playerctl}/bin/playerctl"
            "next"
          ];
        };

        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn = [
            "${pkgs.playerctl}/bin/playerctl"
            "previous"
          ];
        };
      };

      _children = [
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "^Alacritty$";
              };
            }
            { background-effect.blur = true; }
            { geometry-corner-radius = 8; }
            { clip-to-geometry = true; }
          ];
        }
      ];
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      accent-color = "orange";
    };

    "org/gnome/nautilus/preferences" = {
      default-folder-viewer = "icon-view";
      search-filter-time-type = "last_modified";
      show-hidden-files = true;
    };

    "org/gtk/gtk4/settings/file-chooser" = {
      show-hidden = true;
      sort-directories-first = true;
    };
  };
}
