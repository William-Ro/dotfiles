inputs: lib: _:
{
  autoloadedModules =
    let
      optionsDir = ../modules/autoload;
      nixFiles = lib.filterAttrs (n: v: v == "regular" && lib.hasSuffix ".nix" n) (
        builtins.readDir optionsDir
      );
    in
    map (file: optionsDir + "/${file}") (builtins.attrNames nixFiles);

  imports =
    let
      modulePath =
        path:
        if builtins.isPath path then
          path
        else if builtins.pathExists ../modules/${path} then
          ../modules/${path}
        else
          ../modules/${path}.nix;
    in
    builtins.map modulePath;
}
// inputs.home-manager.lib
