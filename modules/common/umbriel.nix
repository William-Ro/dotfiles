{
  inputs,
  lib,
  ...
}:
let
  applications = {
    "Mod+Return" = {
      action = "spawn alacritty";
      repeat = false;
    };
  };
  panels = {
    "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
    "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
    "Mod+Shift+L" = "spawn noctalia msg session lock";
    "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
    "Mod+S" = "spawn noctalia msg panel-toggle control-center";
  };
  media = {
    "XF86AudioRaiseVolume" = {
      action = "spawn noctalia msg volume-up";
      allow_when_locked = true;
    };
    "XF86AudioLowerVolume" = {
      action = "spawn noctalia msg volume-down";
      allow_when_locked = true;
    };
    "XF86AudioMute" = {
      action = "spawn noctalia msg volume-mute";
      allow_when_locked = true;
      repeat = false;
    };
    "XF86AudioPlay" = {
      action = "spawn noctalia msg media toggle";
      allow_when_locked = true;
      repeat = false;
    };
    "XF86AudioNext" = {
      action = "spawn noctalia msg media next";
      allow_when_locked = true;
    };
    "XF86AudioPrev" = {
      action = "spawn noctalia msg media previous";
      allow_when_locked = true;
    };
    "XF86MonBrightnessUp" = {
      action = "spawn noctalia msg brightness-up";
      allow_when_locked = true;
    };
    "XF86MonBrightnessDown" = {
      action = "spawn noctalia msg brightness-down";
      allow_when_locked = true;
    };
  };
  session = {
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    "Mod+Escape" = "session-quit";
    "Mod+Shift+Escape" = {
      action = "shortcuts-inhibit-toggle";
      allow_when_inhibited = true;
      repeat = false;
    };
  };
  windowFocus = {
    "Mod+Left" = "window-focus-left";
    "Mod+Down" = "window-focus-down";
    "Mod+Up" = "window-focus-up";
    "Mod+Right" = "window-focus-right";
    "Mod+H" = "window-focus-left";
    "Mod+J" = "window-focus-down";
    "Mod+K" = "window-focus-up";
    "Mod+L" = "window-focus-right";
    "Mod+F1" = "window-focus-next";
    "Mod+Shift+T" = {
      action = "window-focus-switch-floating";
      repeat = false;
    };
    "Mod+WheelUp" = "window-focus-left";
    "Mod+WheelDown" = "window-focus-right";
  };
  windowActions = {
    "Mod+Shift+Left" = "column-move-left";
    "Mod+Shift+Down" = "window-move-down";
    "Mod+Shift+Up" = "window-move-up";
    "Mod+Shift+Right" = "column-move-right";
    "Mod+T" = {
      action = "window-toggle-floating";
      repeat = false;
    };
    "Mod+P" = {
      action = "window-toggle-pinned";
      repeat = false;
    };
    "Mod+M" = {
      action = "window-toggle-maximize-to-edges";
      repeat = false;
    };
    "Mod+F" = {
      action = "window-toggle-maximize";
      repeat = false;
    };
    "Mod+Ctrl+F" = {
      action = "window-toggle-fullscreen";
      repeat = false;
    };
    "Mod+Alt+F" = {
      action = "window-toggle-windowed-fullscreen";
      repeat = false;
    };
    "Mod+R" = "window-cycle-primary-extent";
    "Mod+Shift+R" = "window-cycle-primary-extent-back";
    "Mod+Minus" = "window-modify-primary-extent -0.02";
    "Mod+Equal" = "window-modify-primary-extent +0.02";
    "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
    "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
    "Mod+Comma" = "window-consume-left";
    "Mod+Period" = "window-consume-right";
    "Mod+Ctrl+Comma" = "window-consume-from-left";
    "Mod+Ctrl+Period" = "window-consume-from-right";
    "Mod+W" = {
      action = "column-toggle-tabbed";
      repeat = false;
    };
    "Mod+Alt+Right" = "column-focus-tab-next";
    "Mod+Alt+Left" = "column-focus-tab-previous";
  };
  scratchpad = {
    "Mod+Shift+Space" = {
      action = "window-move-to-scratchpad";
      repeat = false;
    };
    "Mod+Ctrl+Space" = {
      action = "window-restore-from-scratchpad";
      repeat = false;
    };
    "Mod+Tab" = "scratchpad-focus-next";
    "Mod+Ctrl+Tab" = "scratchpad-toggle";
  };
  view = {
    "Mod+Ctrl+WheelUp" = "zoom-in";
    "Mod+Ctrl+WheelDown" = "zoom-out";
    "Mod+O" = {
      action = "overview-toggle";
      repeat = false;
    };
  };
  workspaces = builtins.listToAttrs (
    lib.concatMap (
      n:
      let
        i = toString n;
      in
      [
        {
          name = "Mod+${i}";
          value = "workspace-switch --index ${i}";
        }
        {
          name = "Mod+Shift+${i}";
          value = "window-move-to-workspace --index ${i}";
        }
      ]
    ) (lib.range 1 9)
  );
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      general = {
        mod_key = "Alt";
        autostart = [ "noctalia" ];
      };

      appearance.blur.radius = 3;

      input.keyboard.numlock_toggle = true;

      layout = {
        extent_presets = [
          0.333
          0.5
          0.667
        ];
        scrolling.default_extent_fraction = 1.0;
      };

      hot_corners.top_left = {
        enabled = true;
        delay_ms = 500;
        action = "overview-open";
      };

      window_rule = [
        { blur = true; }
        {
          match.app_id = "^dev.noctalia.Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 1020;
            height = 900;
          };
        }
        {
          match.app_id = "^dev.noctalia.UmbrielSharePicker$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }
        {
          match.app_id = "^dev.noctalia.UmbrielShortcuts$";
          default_floating = true;
          default_floating_size_px = {
            width = 940;
            height = 640;
          };
        }
        {
          match.title = "^(Picture-in-Picture|Picture in picture)$";
          default_floating = true;
          default_maximize = false;
          default_position = {
            x = 20;
            y = 20;
            anchor = "bottom_right";
          };
        }
        {
          match.title = "^notificationtoasts_.+_desktop";
          default_position = {
            x = 0;
            y = 0;
            anchor = "bottom_right";
          };
          default_focused = false;
          default_pinned = true;
        }
      ];

      layer_rule = [
        {
          match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
          blur = true;
          blur_ignore_alpha = 0.4;
          blur_popups = true;
        }
        {
          match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
          blur_optimized = false;
        }
      ];

      keybinds =
        applications
        // panels
        // media
        // session
        // windowFocus
        // windowActions
        // workspaces
        // scratchpad
        // view;
    };
  };
}
