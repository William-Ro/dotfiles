{
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.stylix.homeModules.stylix ];

  stylix = {
    enable = true;
    autoEnable = false;
    enableReleaseChecks = false;
    base16Scheme = config.scheme;
    polarity = "dark";

    fonts = {
      monospace = {
        name = config.font;
        package = pkgs.nerd-fonts.jetbrains-mono;
      };
      sansSerif = {
        name = config.font;
        package = pkgs.nerd-fonts.jetbrains-mono;
      };
      sizes = {
        applications = 11;
        terminal = 22;
      };
    };

    targets = {
      alacritty.enable = true;
      gtk.enable = true;
      lazygit.enable = true;
      noctalia.enable = true;
      starship.enable = true;
      yazi.enable = true;
    };
  };
}
