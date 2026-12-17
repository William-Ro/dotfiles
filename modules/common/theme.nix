{ config, pkgs, ... }:
let
  paletteFile = pkgs.writeText "palette.json" (
    builtins.toJSON (
      let
        palette = config.programs.noctalia.customPalettes.stylix;
      in
      palette // { light = palette.dark; }
    )
  );

  templates = "${pkgs.noctalia}/share/noctalia/assets/templates";

  rendered =
    pkgs.runCommand "noctalia-themes"
      {
        nativeBuildInputs = [ pkgs.noctalia ];
      }
      ''
        export HOME=$TMPDIR
        mkdir -p $out
        noctalia theme --theme-json ${paletteFile} --both -r ${templates}/umbriel/umbriel.toml:$out/umbriel.toml
        noctalia theme --theme-json ${paletteFile} --both -r ${templates}/luciole/colors.toml:$out/luciole.toml
      '';
in
{
  xdg.configFile = {
    "umbriel/noctalia.toml".source = "${rendered}/umbriel.toml";
    "luciole/colors.toml".source = "${rendered}/luciole.toml";
  };

  programs.umbriel.settings.include.optional.files = [ "noctalia.toml" ];
}
