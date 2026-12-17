{ config, ... }:
{
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal = {
          family = "${config.font}";
        };
        size = 22.0;
      };
      window = {
        padding = {
          x = 12;
          y = 12;
        };
        dynamic_padding = true;
        opacity = 0.9;
        blur = true;
        dimensions = {
          columns = 100;
          lines = 30;
        };
      };

      colors = {
        primary = {
          inherit (config.palette.terminal) background foreground;
        };
        cursor = {
          text = config.palette.terminal.cursor_text;
          inherit (config.palette.terminal) cursor;
        };
        selection = {
          text = config.palette.terminal.selection_fg;
          background = config.palette.terminal.selection_bg;
        };
        inherit (config.palette.terminal) normal bright;
      };
    };
  };
}
