{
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
    "common/fish"
    "common/atuin"
    "common/umbriel"
    "common/stylix"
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
      kubectl
      helmfile
      kubernetes-helm
      fluxcd
      fluxcd-operator
      k9s
      talosctl
      chromium
      cursor-cli
    ];
  };

  home.stateVersion = "26.11";
}
