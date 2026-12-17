{ config, ... }:
let
  inherit (config) palette;
  inherit (palette) terminal;
in
{
  programs.herdr = {
    enable = true;

    settings = {
      onboarding = false;

      theme = {
        name = "terminal";
        auto_switch = false;
        custom = {
          accent = palette.primary;
          panel_bg = palette.surface;
          sidebar_bg = palette.surface;
          active_row_bg = palette.surface_container;
          selection_bg = palette.surface_container;
          surface0 = palette.surface_container;
          surface1 = palette.outline_variant;
          surface_dim = palette.surface;
          overlay0 = terminal.bright.black;
          overlay1 = palette.on_surface_variant;
          text = palette.on_surface;
          subtext0 = palette.on_surface_variant;
          mauve = terminal.normal.magenta;
          green = terminal.normal.green;
          yellow = terminal.normal.yellow;
          red = terminal.normal.red;
          blue = terminal.normal.blue;
          teal = terminal.normal.cyan;
          peach = palette.tertiary;
        };
      };

      ui = {
        accent = palette.primary;
        status_indicators = "symbols";
        toast.delivery = "herdr";
        sound.enabled = true;
      };
    };
  };
}
