{ config, ... }:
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
      palette = config.greeterPalette;
    };
  };
}
