{ inputs, pkgs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      include.files = [ "${pkgs.umbriel}/share/umbriel/config.toml" ];
      general.autostart = [ "noctalia" ];
      keybinds."Mod+Return" = {
        action = "spawn alacritty";
        repeat = false;
      };
    };
  };
}
