_: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
      };
      truenas = {
        hostname = "192.168.1.42";
        user = "truenas_admin";
      };
    };
  };
}
