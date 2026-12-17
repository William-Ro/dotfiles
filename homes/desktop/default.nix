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
    "common/vscode"
    "common/yazi"
    "common/zsh"
    "common/starship"
    "common/umbriel"
    "common/theme"
    "common/herdr"
    "common/opencode"

    "gaming"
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
      talosctl
      chromium
      rustdesk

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

  programs.umbriel.settings.output.DP-3.workspaces = 9;

  programs.noctalia.settings.lockscreen_widgets = {
    enabled = true;
    widget = {
      "lockscreen-login-box@DP-3" = {
        type = "login_box";
        output = "DP-3";
        settings.layout = "compact";
      };
      clock_main = {
        type = "clock";
        output = "DP-3";
        cx = 1280.0;
        cy = 520.0;
        box_width = 480.0;
        box_height = 160.0;
        settings.format = "{:%H:%M}";
      };
    };
  };

  home.stateVersion = "26.11";
}
