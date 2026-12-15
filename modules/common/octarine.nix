{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.nur.overlays.default ];

  home.packages = [
    pkgs.nur.repos.dzoidberg.octarine-bin
  ];
}
