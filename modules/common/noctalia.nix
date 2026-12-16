{ config, ... }:
{
  programs.noctalia = {
    enable = true;
    settings.shell.font = config.font;
  };
}
