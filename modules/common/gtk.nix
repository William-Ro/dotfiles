{ pkgs, ... }:
{
  gtk.theme = {
    name = "gruvbox-dark";
    package = pkgs.gruvbox-dark-gtk;
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
