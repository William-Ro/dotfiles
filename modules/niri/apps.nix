{ pkgs, ... }:
{
  home.packages = with pkgs; [
    nautilus
    blueman
    networkmanagerapplet
    cliphist
    brightnessctl
    playerctl
    pavucontrol
  ];

  services.polkit-gnome.enable = true;
}
