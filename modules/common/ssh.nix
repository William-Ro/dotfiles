_: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
      };
      node-01 = {
        hostname = "192.168.1.50";
        user = "deishuu";
      };
      node-02 = {
        hostname = "192.168.1.51";
        user = "deishuu";
      };
      node-03 = {
        hostname = "192.168.1.52";
        user = "deishuu";
      };
      raspberrypi = {
        hostname = "192.168.1.53";
        user = "deishuu";
      };
      truenas = {
        hostname = "192.168.1.42";
        user = "truenas_admin";
      };
    };
  };
}
