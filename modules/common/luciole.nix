{ inputs, pkgs, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    package = pkgs.luciole;
    settings = {
      schema_version = 1;
      browser = {
        view_mode = "grid";
        chooser_view_mode = "grid";
        show_hidden = true;
      };
    };
  };
}
