{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = lib.imports [
    # Common packages
    "common/alacritty"
    "common/fastfetch"
    "common/firefox"
    "common/git"
    "common/home"
    "common/lazygit"
    "common/ssh"
    "common/discord"
    "common/easyeffects"
    "common/yazi"
    "common/zsh"
    "common/starship"
    "common/vscode"

    # gaming
    "gaming"

    # gnome
    "gnome/extensions"
    "gnome/settings"
  ];

  home = {
    packages = with pkgs; [
      spotify
      obsidian
      feishin
      gh
      kubectl
      helmfile
      kubernetes-helm
      fluxcd
      fluxcd-operator
      k9s
      chromium

      # AI
      herdr
      claude-code
      antigravity-cli
      codex
      github-copilot-cli
      cursor-cli
    ];

    # the nixpkgs copilot runs as `node .../index.js`, which herdr can't recognize without this hint
    shellAliases.copilot = "HERDR_AGENT=copilot copilot";
  };

  gtk = {
    enable = true;
    font = {
      name = "${config.font}";
      size = 11;
    };
    gtk4.theme = config.gtk.theme;
  };

  home.stateVersion = "24.05";
}
