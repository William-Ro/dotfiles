{ pkgs, ... }:
{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "github-copilot-cli-herdr-${pkgs.github-copilot-cli.version}";
      paths = [ pkgs.github-copilot-cli ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/copilot --set HERDR_AGENT copilot
      '';
      meta.mainProgram = "copilot";
    })
  ];
}
