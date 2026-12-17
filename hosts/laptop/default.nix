{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = lib.imports [
    ./hardware-configuration.nix
    "system/nix"
    "system/packages"
    "system/locale"
    "system/audio"
    "system/virtualisation"
    "gaming/steam"
    "system/desktop"
    "system/stylix"
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
    initrd.systemd = {
      tpm2.enable = true;
    };
  };

  hardware = {
    enableRedistributableFirmware = true;
    bluetooth.enable = true;
  };

  networking.networkmanager.enable = true;

  services = {
    printing.enable = true;
    twingate.enable = true;
  };

  programs = {
    fish.enable = true;
  };

  users.users.${config.username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "podman"
    ];
    shell = pkgs.fish;
  };

  system.stateVersion = "26.11";
}
