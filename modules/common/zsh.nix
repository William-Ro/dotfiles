{ config, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  programs.zsh = {
    enable = true;
    autosuggestion = {
      enable = true;
      highlight = "fg=${colors.base03}";
    };
    syntaxHighlighting = {
      enable = true;
      styles = {
        command = "fg=${colors.base0D}";
        builtin = "fg=${colors.base0D}";
        function = "fg=${colors.base0D}";
        alias = "fg=${colors.base0D}";
        precommand = "fg=${colors.base0D},underline";
        reserved-word = "fg=${colors.base0C}";
        commandseparator = "fg=${colors.base04}";
        path = "fg=${colors.base05},underline";
        globbing = "fg=${colors.base0E}";
        single-quoted-argument = "fg=${colors.base0B}";
        double-quoted-argument = "fg=${colors.base0B}";
        unknown-token = "fg=${colors.base08}";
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
