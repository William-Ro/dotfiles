{ config, ... }:
let
  inherit (config) palette;
in
{
  programs.zsh = {
    enable = true;
    autosuggestion = {
      enable = true;
      highlight = "fg=${palette.terminal.bright.black}";
    };
    syntaxHighlighting = {
      enable = true;
      styles = {
        command = "fg=${palette.primary}";
        builtin = "fg=${palette.primary}";
        function = "fg=${palette.primary}";
        alias = "fg=${palette.primary}";
        precommand = "fg=${palette.primary},underline";
        reserved-word = "fg=${palette.tertiary}";
        commandseparator = "fg=${palette.on_surface_variant}";
        path = "fg=${palette.on_surface},underline";
        globbing = "fg=${palette.secondary}";
        single-quoted-argument = "fg=${palette.terminal.normal.green}";
        double-quoted-argument = "fg=${palette.terminal.normal.green}";
        unknown-token = "fg=${palette.error}";
      };
    };
    enableCompletion = false;
  };

  home.shellAliases = {
    ll = "lsd -lh --group-dirs=first";
    la = "lsd -a --group-dirs=first";
    l = "lsd --group-dirs=first";
    lla = "lsd -lha --group-dirs=first";
    ls = "lsd --group-dirs=first";
    cat = "bat";
    vim = "nvim";
    vi = "nvim";
    v = "nvim";
    lg = "lazygit";
    k = "kubectl";
  };
}
