_: {
  programs.opencode = {
    enable = true;

    cli = {
      theme = {
        name = "system";
        mode = "dark";
      };
      animations = true;
      session = {
        sidebar = "hide";
        thinking = "show";
        new_location = "launch";
        permissions = "prompt";
      };
    };
  };
}
