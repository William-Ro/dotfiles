{ config, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;

  box = format: {
    type = "custom";
    outputColor = colors.base0D;
    inherit format;
  };

  row = color: type: key: {
    inherit type key;
    keyColor = color;
  };

  system = row colors.base0B;
  hardware = row colors.base0D;
  software = row colors.base0A;
in
{
  programs.fastfetch = {
    enable = true;

    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

      logo = "nixos-linux";

      display = {
        color = {
          keys = colors.base0B;
          title = colors.base0D;
        };
        percent.type = 9;
        separator = " 󰁔 ";
      };

      modules = [
        (box "┌──────────── OS Information ────────────┐")
        (
          system "title" " ╭─ "
          // {
            color = {
              user = colors.base0B;
              host = colors.base0B;
            };
          }
        )
        (system "os" " ├─ ")
        (system "kernel" " ├─ ")
        (system "packages" " ├─ ")
        (system "font" " ├─ 󰌵")
        (system "shell" " ╰─  ")

        (box "├───────── Hardware Information ─────────┤")
        (hardware "display" " ╭─ 󰍹 " // { compactType = "original-with-refresh-rate"; })
        (hardware "cpu" " ├─ 󰍛 ")
        (hardware "gpu" " ├─  ")
        (hardware "disk" " ├─ 󱛟 ")
        (hardware "memory" " ╰─  ")

        (box "├───────── Software Information ─────────┤")
        (software "wm" " ╭─  ")
        (software "terminal" " ╰─  ")

        (box "└────────────────────────────────────────┘")
        {
          type = "custom";
          format = "   {#39}   {#34}    {#36}    {#35}    {#34}    {#33}    {#32}    {#31} ";
        }
        "break"
      ];
    };
  };
}
