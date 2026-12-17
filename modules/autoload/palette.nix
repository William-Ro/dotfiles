{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    palette = lib.mkOption { type = lib.types.attrs; };
    paletteFile = lib.mkOption { type = lib.types.package; };
    greeterPalette = lib.mkOption { type = lib.types.attrs; };
  };

  config = {
    greeterPalette =
      removeAttrs config.palette [
        "name"
        "terminal"
        "surface_container"
        "outline_variant"
      ]
      // {
        surface_variant = config.palette.surface_container;
        outline = config.palette.outline_variant;
        shadow = config.palette.surface;
      };

    paletteFile = pkgs.writeText "palette.json" (
      builtins.toJSON {
        version = 2;
        dark = removeAttrs config.palette [ "name" ];
        light = removeAttrs config.palette [ "name" ];
      }
    );

    palette = {
      name = "Kemuri Hokkaido";

      primary = "#CBAA7F";
      on_primary = "#141211";
      secondary = "#597885";
      on_secondary = "#B19F8D";
      tertiary = "#9F6E53";
      on_tertiary = "#141211";
      error = "#A64616";
      on_error = "#141211";
      surface = "#141211";
      on_surface = "#B19F8D";
      surface_container = "#1C1E1E";
      on_surface_variant = "#B19F8D";
      outline_variant = "#272E31";
      hover = "#A64616";
      on_hover = "#B19F8D";

      terminal = {
        background = "#141211";
        foreground = "#B19F8D";
        cursor = "#B19F8D";
        cursor_text = "#141211";
        selection_bg = "#B19F8D";
        selection_fg = "#141211";
        normal = {
          black = "#141211";
          red = "#A64616";
          green = "#7F9DA4";
          yellow = "#CBAA7F";
          blue = "#597885";
          magenta = "#9F6E53";
          cyan = "#71888F";
          white = "#B19F8D";
        };
        bright = {
          black = "#3E3C3B";
          red = "#B6673F";
          green = "#96AEB4";
          yellow = "#D4B996";
          blue = "#76909A";
          magenta = "#B08871";
          cyan = "#8A9DA3";
          white = "#BFB0A1";
        };
      };
    };
  };
}
