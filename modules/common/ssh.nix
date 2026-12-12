_: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };
      node-01 = {
        HostName = "192.168.1.50";
        User = "deishuu";
      };
      node-02 = {
        HostName = "192.168.1.51";
        User = "deishuu";
      };
      node-03 = {
        HostName = "192.168.1.52";
        User = "deishuu";
      };
      raspberrypi = {
        HostName = "192.168.1.53";
        User = "deishuu";
      };
      truenas = {
        HostName = "192.168.1.42";
        User = "truenas_admin";
      };
    };
  };
}
