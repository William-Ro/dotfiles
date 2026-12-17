{
  inputs,
  lib,
  ...
}:
let
  once = action: {
    inherit action;
    repeat = false;
  };
  locked = action: {
    inherit action;
    allow_when_locked = true;
  };
  lockedOnce = action: locked action // { repeat = false; };
  spawn = command: "spawn ${command}";
  noctalia = command: spawn "noctalia msg ${command}";

  floating = width: height: {
    default_floating = true;
    default_floating_size_px = { inherit width height; };
  };
  bottomRight = x: y: {
    default_position = {
      inherit x y;
      anchor = "bottom_right";
    };
  };

  applications = {
    "Mod+Return" = once (spawn "alacritty");
  };

  panels = {
    "Mod+Space" = noctalia "panel-toggle launcher";
    "Mod+Shift+S" = noctalia "screenshot-region";
    "Mod+Shift+L" = noctalia "session lock";
    "Mod+V" = noctalia "panel-toggle clipboard";
    "Mod+S" = noctalia "panel-toggle control-center";
  };

  media = {
    "XF86AudioRaiseVolume" = locked (noctalia "volume-up");
    "XF86AudioLowerVolume" = locked (noctalia "volume-down");
    "XF86AudioMute" = lockedOnce (noctalia "volume-mute");
    "XF86AudioPlay" = lockedOnce (noctalia "media toggle");
    "XF86AudioNext" = locked (noctalia "media next");
    "XF86AudioPrev" = locked (noctalia "media previous");
    "XF86MonBrightnessUp" = locked (noctalia "brightness-up");
    "XF86MonBrightnessDown" = locked (noctalia "brightness-down");
  };

  session = {
    "Mod+Q" = once "window-close";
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
    "Mod+Shift+T" = once "window-focus-switch-floating";
    "Mod+WheelUp" = "window-focus-left";
    "Mod+WheelDown" = "window-focus-right";
  };

  windowActions = {
    "Mod+Shift+Left" = "column-move-left";
    "Mod+Shift+Down" = "window-move-down";
    "Mod+Shift+Up" = "window-move-up";
    "Mod+Shift+Right" = "column-move-right";
    "Mod+T" = once "window-toggle-floating";
    "Mod+P" = once "window-toggle-pinned";
    "Mod+M" = once "window-toggle-maximize-to-edges";
    "Mod+F" = once "window-toggle-maximize";
    "Mod+Ctrl+F" = once "window-toggle-fullscreen";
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
    "Mod+W" = once "column-toggle-tabbed";
  };

  scratchpad = {
    "Mod+Shift+Space" = once "window-move-to-scratchpad";
    "Mod+Ctrl+Space" = once "window-restore-from-scratchpad";
    "Mod+Tab" = "scratchpad-focus-next";
    "Mod+Ctrl+Tab" = "scratchpad-toggle";
  };

  view = {
    "Mod+Ctrl+WheelUp" = "zoom-in";
    "Mod+Ctrl+WheelDown" = "zoom-out";
    "Mod+O" = once "overview-toggle";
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

  animation = {
    enabled = true;
    duration_ms = 195;
    curve = "cinematic";

    beziers = {
      cinematic = [
        0.16
        0.84
        0.24
        1.0
      ];
      window_flow = [
        0.20
        0.75
        0.25
        1.0
      ];
      workspace_flow = [
        0.20
        0.80
        0.24
        1.0
      ];
    };

    springs.apparition = {
      damping = 0.70;
      stiffness = 240;
    };

    windows_in = {
      enabled = true;
      curve = "apparition";
      style = "popin";
      scale = 0.90;
    };

    windows_out = {
      enabled = true;
      duration_ms = 165;
      curve = "easeoutcubic";
      style = "fade";
    };

    windows_move = {
      enabled = true;
      duration_ms = 195;
      curve = "window_flow";
    };

    workspaces = {
      enabled = true;
      duration_ms = 225;
      curve = "workspace_flow";
    };

    overview = {
      enabled = true;
      duration_ms = 280;
      curve = "cinematic";
      workspace_curve = "workspace_flow";
    };

    scratchpad = {
      enabled = true;
      duration_ms = 215;
      curve = "easeinoutcubic";
      dim = 0.42;
      blur = false;
    };

    border = {
      enabled = false;
      duration_ms = 200;
      curve = "ease";
    };

    dim_unfocused = {
      enabled = false;
      duration_ms = 200;
      curve = "ease";
      dim = 0.0;
    };

    layers = {
      enabled = true;
      duration_ms = 175;
      curve = "easeoutcubic";
    };
  };

  windowRules = [
    { blur = true; }
    ({ match.app_id = "^dev.noctalia.Noctalia$"; } // floating 1020 900)
    ({ match.app_id = "^dev.noctalia.UmbrielSharePicker$"; } // floating 800 600)
    ({ match.app_id = "^dev.noctalia.UmbrielShortcuts$"; } // floating 940 640)
    (
      {
        match.title = "^(Picture-in-Picture|Picture in picture)$";
        default_floating = true;
        default_maximize = false;
      }
      // bottomRight 20 20
    )
    (
      {
        match.title = "^notificationtoasts_.+_desktop";
        default_focused = false;
        default_pinned = true;
      }
      // bottomRight 0 0
    )
  ];

  layerRules = [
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
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      inherit
        general
        animation
        appearance
        input
        layout
        ;
      window_rule = windowRules;
      layer_rule = layerRules;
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
