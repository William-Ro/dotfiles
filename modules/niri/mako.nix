{ config, ... }:
{
  services.mako = {
    enable = true;

    settings = {
      anchor = "top-right";
      layer = "overlay";
      margin = 12;
      padding = 10;
      width = 340;
      border-size = 2;
      border-radius = 8;
      border-color = "#d65d0e";
      background-color = "#282828f2";
      text-color = "#ebdbb2";
      font = "${config.font} 11";
      default-timeout = 5000;
      max-visible = 5;
      icons = true;
      markup = true;
      actions = true;
    };
  };
}
