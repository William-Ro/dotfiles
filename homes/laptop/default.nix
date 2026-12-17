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

  programs.noctalia.settings.lockscreen_widgets = {
    enabled = true;
    widget = {
      "lockscreen-login-box@eDP-1" = {
        type = "login_box";
        output = "eDP-1";
        settings.layout = "compact";
      };
      clock_main = {
        type = "clock";
        output = "eDP-1";
        cx = 960.0;
        cy = 380.0;
        box_width = 480.0;
        box_height = 160.0;
        settings.format = "{:%H:%M}";
      };
    };
  };

  home.stateVersion = "26.11";
}
