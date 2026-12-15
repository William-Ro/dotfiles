{ pkgs, ... }:
let
  pname = "silverbullet-desktop";
  version = "3.0.2";

  src = pkgs.fetchurl {
    url = "https://release.silverbullet.md/electron/artifacts/${version}/linux/x64/SilverBullet-${version}-linux-x86_64.AppImage";
    hash = "sha256-LRLF+AT5LSPIvzSauIAuiWObjVyaOePHmSp1cBxjg80=";
  };

  extracted = pkgs.appimageTools.extract { inherit pname version src; };
in
{
  home.packages = [
    (pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      extraInstallCommands = ''
        for f in ${extracted}/*.desktop; do
          install -Dm644 "$f" "$out/share/applications/${pname}.desktop"
        done
        sed -i 's|^Exec=.*|Exec=${pname} %U|' $out/share/applications/${pname}.desktop
        if [ -d ${extracted}/usr/share/icons ]; then
          mkdir -p $out/share
          cp -r ${extracted}/usr/share/icons $out/share/
        fi
      '';
    })
  ];
}
