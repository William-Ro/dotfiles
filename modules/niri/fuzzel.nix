{ config, pkgs, ... }:
{
  programs.fuzzel = {
    enable = true;

    settings = {
      main = {
        font = "${config.font}:size=11";
        terminal = "${pkgs.alacritty}/bin/alacritty";
        layer = "overlay";
        width = 40;
        lines = 10;
        show-icons = true;
      };

      colors = {
        background = "f2282828";
        text = "ffebdbb2";
        match = "ffd65d0e";
        selection = "ff3c3836";
        selection-text = "ffebdbb2";
        border = "ffd65d0e";
      };

      border = {
        width = 2;
        radius = 8;
      };
    };
  };
}
