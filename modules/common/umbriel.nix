{ inputs, pkgs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      include.files = [ "${pkgs.umbriel}/share/umbriel/config.toml" ];
      general = {
        mod_key = "Alt";
        autostart = [ "noctalia" ];
      };
      layout.scrolling.default_extent_fraction = 1.0;
      keybinds = {
        "Mod+Return" = {
          action = "spawn alacritty";
          repeat = false;
        };
        "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Ctrl+Tab" = "scratchpad-toggle";
        "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
        "Mod+Shift+L" = "spawn noctalia msg session lock";
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+S" = "spawn noctalia msg panel-toggle control-center";
      };
    };
  };
}
