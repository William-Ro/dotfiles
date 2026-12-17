{ config, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;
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
          accent = colors.base0D;
          panel_bg = colors.base00;
          sidebar_bg = colors.base00;
          active_row_bg = colors.base01;
          selection_bg = colors.base01;
          surface0 = colors.base01;
          surface1 = colors.base03;
          surface_dim = colors.base00;
          overlay0 = colors.base03;
          overlay1 = colors.base04;
          text = colors.base05;
          subtext0 = colors.base04;
          mauve = colors.base0E;
          green = colors.base0B;
          yellow = colors.base0A;
          red = colors.base08;
          blue = colors.base0D;
          teal = colors.base0C;
          peach = colors.base09;
        };
      };

      ui = {
        accent = colors.base0D;
        status_indicators = "symbols";
        toast.delivery = "herdr";
        sound.enabled = true;
      };
    };
  };
}
