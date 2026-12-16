{ config, ... }:
{
  programs.noctalia = {
    enable = true;
    settings = {
      shell.font = config.font;

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = config.theme;
      };

      wallpaper = {
        enabled = true;
        default.path = config.wallpaper;
      };

      idle.behavior = {
        lock = {
          timeout = 900;
          action = "lock";
        };
        suspend = {
          timeout = 1800;
          action = "lock_and_suspend";
        };
      };
    };
  };
}
