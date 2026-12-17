_: {
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      sync_address = "https://atuin.internal.reli.cc";
      auto_sync = true;
    };
  };
}
