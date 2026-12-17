{ config, ... }:
let
  inherit (config.palette.terminal) normal;

  box = format: {
    type = "custom";
    outputColor = normal.blue;
    inherit format;
  };

  row = color: type: key: {
    inherit type key;
    keyColor = color;
  };

  system = row normal.green;
  hardware = row normal.blue;
  software = row normal.yellow;
in
{
  programs.fastfetch = {
    enable = true;

    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

      logo = "nixos-linux";

      display = {
        color = {
          keys = normal.green;
          title = normal.blue;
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
              user = normal.green;
              host = normal.green;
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
