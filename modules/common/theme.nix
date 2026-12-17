{ config, pkgs, ... }:
let
  templates = "${pkgs.noctalia}/share/noctalia/assets/templates";

  rendered =
    pkgs.runCommand "noctalia-themes"
      {
        nativeBuildInputs = [ pkgs.noctalia ];
      }
      ''
        export HOME=$TMPDIR
        mkdir -p $out
        noctalia theme --theme-json ${config.paletteFile} --both -r ${templates}/umbriel/umbriel.toml:$out/umbriel.toml
        noctalia theme --theme-json ${config.paletteFile} --both -r ${templates}/luciole/colors.toml:$out/luciole.toml
      '';
in
{
  xdg.configFile = {
    "umbriel/noctalia.toml".source = "${rendered}/umbriel.toml";
    "luciole/colors.toml".source = "${rendered}/luciole.toml";
  };

  programs.umbriel.settings.include.optional.files = [ "noctalia.toml" ];
}
