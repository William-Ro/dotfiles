{
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = {
          x = 12;
          y = 12;
        };
        dynamic_padding = true;
        dimensions = {
          columns = 100;
          lines = 30;
        };
      };
    };
  };
}
