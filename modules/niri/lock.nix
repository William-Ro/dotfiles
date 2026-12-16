{ config, pkgs, ... }:
{
  programs.swaylock = {
    enable = true;

    settings = {
      color = "282828";
      inside-color = "282828";
      ring-color = "504945";
      key-hl-color = "d65d0e";
      text-color = "ebdbb2";
      line-color = "282828";
      show-failed-attempts = true;
      indicator-radius = 120;
      indicator-thickness = 8;
      font = "${config.font}";
      font-size = 24;
    };
  };

  services.swayidle = {
    enable = true;

    timeouts = [
      {
        timeout = 900;
        command = "${pkgs.swaylock}/bin/swaylock";
      }
    ];

    events = {
      before-sleep = "${pkgs.swaylock}/bin/swaylock";
      lock = "${pkgs.swaylock}/bin/swaylock";
    };
  };
}
