{ config, inputs, ... }:
{
  imports = [ inputs.stylix.nixosModules.stylix ];

  stylix = {
    enable = true;
    autoEnable = false;
    enableReleaseChecks = false;
    base16Scheme = config.scheme;
    polarity = "dark";

    targets.gtk.enable = true;
  };
}
