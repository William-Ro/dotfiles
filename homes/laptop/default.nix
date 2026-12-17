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
    "common/luciole"
    "common/noctalia"
    "common/ssh"
    "common/equibop"
    "common/easyeffects"
    "common/yazi"
    "common/zsh"
    "common/starship"
    "common/umbriel"
    "common/theme"
    "common/herdr"
    "common/opencode"
    "common/vscode"

    "gaming"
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
      talosctl
      chromium

      claude-code
      antigravity-cli
      codex
      github-copilot-cli
      cursor-cli
    ];

    shellAliases.copilot = "HERDR_AGENT=copilot copilot";
  };

  gtk = {
    enable = true;
    font = {
      name = "${config.font}";
      size = 11;
    };
  };

  programs.umbriel.settings.output.eDP-1.workspaces = 9;

  home.stateVersion = "24.05";
}
