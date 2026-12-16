{ pkgs, ... }:
let
  tomlFormat = pkgs.formats.toml { };
in
{
  xdg.configFile."umbriel/config.toml".source = tomlFormat.generate "umbriel-config.toml" {
    include.files = [ "${pkgs.umbriel}/share/umbriel/config.toml" ];
    general.autostart = [ "noctalia" ];
    keybinds."Mod+Return" = {
      action = "spawn alacritty";
      repeat = false;
    };
  };
}
