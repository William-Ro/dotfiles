{ config, lib, ... }:
let
  inherit (config) palette;
  inherit (palette) terminal;

  channel = hex: offset: lib.fromHexString (builtins.substring offset 2 (lib.removePrefix "#" hex));

  hex2 =
    n:
    let
      s = lib.toHexString n;
    in
    if builtins.stringLength s == 1 then "0${s}" else s;

  mix =
    base: tint: weight:
    "#"
    +
      lib.concatMapStrings
        (
          offset:
          hex2 (
            builtins.floor ((channel base offset) * (1.0 - weight) + (channel tint offset) * weight + 0.5)
          )
        )
        [
          0
          2
          4
        ];

  colors = {
    primary = palette.primary;
    secondary = palette.secondary;
    accent = palette.tertiary;
    error = palette.error;
    warning = terminal.normal.yellow;
    success = terminal.normal.green;
    info = terminal.normal.cyan;
    text = palette.on_surface;
    textMuted = palette.secondary;
    background = palette.surface;
    backgroundPanel = palette.surface_container;
    backgroundElement = palette.surface_container;
    border = terminal.bright.black;
    borderActive = palette.primary;
    diffAdded = terminal.normal.green;
    diffRemoved = terminal.normal.red;
    diffContext = palette.secondary;
    diffHunkHeader = palette.secondary;
    diffHighlightAdded = terminal.bright.green;
    diffHighlightRemoved = terminal.bright.red;
    diffAddedBg = mix palette.surface terminal.normal.green 0.15;
    diffRemovedBg = mix palette.surface terminal.normal.red 0.15;
    diffContextBg = palette.surface_container;
    diffLineNumber = palette.secondary;
    diffAddedLineNumberBg = mix palette.surface terminal.normal.green 0.25;
    diffRemovedLineNumberBg = mix palette.surface terminal.normal.red 0.25;
    markdownText = palette.on_surface;
    markdownHeading = palette.primary;
    markdownLink = palette.secondary;
    markdownLinkText = terminal.normal.cyan;
    markdownCode = terminal.normal.green;
    markdownBlockQuote = palette.secondary;
    markdownEmph = palette.tertiary;
    markdownStrong = palette.primary;
    markdownHorizontalRule = terminal.bright.black;
    markdownListItem = palette.primary;
    markdownListEnumeration = terminal.normal.cyan;
    markdownImage = palette.secondary;
    markdownImageText = terminal.normal.cyan;
    markdownCodeBlock = palette.on_surface;
    syntaxComment = palette.secondary;
    syntaxKeyword = terminal.normal.magenta;
    syntaxFunction = palette.primary;
    syntaxVariable = palette.on_surface;
    syntaxString = terminal.normal.green;
    syntaxNumber = terminal.bright.yellow;
    syntaxType = terminal.normal.cyan;
    syntaxOperator = palette.on_surface_variant;
    syntaxPunctuation = palette.on_surface_variant;
  };
in
{
  programs.opencode = {
    enable = true;

    themes.${palette.name}.theme = lib.mapAttrs (_: color: {
      dark = color;
      light = color;
    }) colors;

    cli = {
      theme = {
        name = palette.name;
        mode = "dark";
      };
      animations = true;
      session = {
        sidebar = "hide";
        thinking = "show";
        new_location = "launch";
        permissions = "prompt";
      };
    };
  };
}
