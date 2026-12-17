{ config, ... }:
let
  inherit (config) palette;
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
        inherit (palette)
          primary
          on_primary
          secondary
          on_secondary
          tertiary
          on_tertiary
          error
          on_error
          surface
          on_surface
          on_surface_variant
          hover
          on_hover
          ;
        surface_variant = palette.surface_container;
        outline = palette.outline_variant;
        shadow = palette.surface;
      };
    };
  };
}
