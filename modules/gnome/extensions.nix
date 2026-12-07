{ pkgs, ... }:
{
  home.packages = with pkgs.gnomeExtensions; [
    appindicator
    clipboard-indicator
    no-overview
    blur-my-shell
  ];
}
