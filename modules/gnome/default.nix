{ pkgs, ... }:
{
  services = {
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
    };
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };

  environment.gnome.excludePackages = with pkgs; [
    epiphany
    gnome-tour
    gnome-music
    totem
    geary
    gnome-calendar
    gnome-contacts
    gnome-maps
    gnome-weather
    simple-scan
    yelp
  ];

}
