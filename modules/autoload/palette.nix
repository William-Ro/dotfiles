{
  config,
  lib,
  pkgs,
  ...
}:
let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  options = {
    scheme = lib.mkOption { type = lib.types.path; };
    palette = lib.mkOption { type = lib.types.attrs; };
    greeterPalette = lib.mkOption { type = lib.types.attrs; };
  };

  config = {
    scheme = "${pkgs.base16-schemes}/share/themes/kanagawa.yaml";

    greeterPalette =
      removeAttrs config.palette [
        "terminal"
        "surface_container"
        "outline_variant"
      ]
      // {
        surface_variant = config.palette.surface_container;
        outline = config.palette.outline_variant;
        shadow = config.palette.surface;
      };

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
      surface_container = colors.base01;
      on_surface_variant = colors.base04;
      outline_variant = colors.base03;
      hover = colors.base0C;
      on_hover = colors.base00;

      terminal = {
        background = colors.base00;
        foreground = colors.base05;
        cursor = colors.base05;
        cursor_text = colors.base00;
        selection_bg = colors.base02;
        selection_fg = colors.base05;
        normal = {
          black = colors.base00;
          red = colors.base08;
          green = colors.base0B;
          yellow = colors.base0A;
          blue = colors.base0D;
          magenta = colors.base0E;
          cyan = colors.base0C;
          white = colors.base05;
        };
        bright = {
          black = colors.base03;
          red = colors.base08;
          green = colors.base0B;
          yellow = colors.base0A;
          blue = colors.base0D;
          magenta = colors.base0E;
          cyan = colors.base0C;
          white = colors.base07;
        };
      };
    };
  };
}
