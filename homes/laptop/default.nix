{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = lib.imports [
    "common/alacritty"
    "common/fastfetch"
    "common/firefox"
    "common/git"
    "common/home"
    "common/lazygit"
    "common/octarine"
    "common/silverbullet"
    "common/ssh"
    "common/discord"
    "common/easyeffects"
    "common/yazi"
    "common/zsh"
    "common/starship"
    "common/vscode"

    "gaming"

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

      herdr
      claude-code
      antigravity-cli
      codex
      github-copilot-cli
      cursor-cli
      opencode
    ];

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
