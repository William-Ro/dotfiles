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
    "common/ssh"
    "common/discord"
    "common/easyeffects"
    "common/vscode"
    "common/yazi"
    "common/zsh"
    "common/starship"

    "gaming"

    "niri/settings"
    "niri/waybar"
    "niri/fuzzel"
    "niri/mako"
    "niri/lock"
    "niri/apps"
  ];

  home = {
    packages = with pkgs; [
      spotify
      obsidian
      gh
      kubectl
      helmfile
      kubernetes-helm
      fluxcd
      fluxcd-operator
      k9s
      chromium
      rustdesk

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
