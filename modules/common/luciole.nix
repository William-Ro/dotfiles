{ inputs, pkgs, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    package = pkgs.luciole;
  };
}
