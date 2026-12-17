{ config, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  programs = {
    umbriel.enable = true;
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings.appearance = {
      scheme = "Synced";
      theme_mode = "dark";
      font_family = config.font;
      palette = {
        primary = colors.base0D;
        on_primary = colors.base00;
        secondary = colors.base0E;
        on_secondary = colors.base00;
        tertiary = colors.base0C;
        on_tertiary = colors.base00;
        error = colors.base08;
        on_error = colors.base00;
        surface = colors.base00;
        on_surface = colors.base05;
        on_surface_variant = colors.base04;
        surface_variant = colors.base01;
        outline = colors.base03;
        shadow = colors.base00;
        hover = colors.base0C;
        on_hover = colors.base00;
      };
    };
  };
}
