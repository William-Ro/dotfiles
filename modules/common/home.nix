{
  config,
  pkgs,
  ...
}:
{

  home = {
    inherit (config) username;
    homeDirectory = config.home_path;
    packages = with pkgs; [
      home-manager
      fontconfig
      which

      alejandra

      zip
      xz
      unzip
      p7zip

      lsd
      bat
      jq
      tree
      htop
      tldr
      killall
      nerdfetch
      pipes

      glow
      btop

      mpv
      imv
      ffmpegthumbnailer

      dig
      openssl
      wl-clipboard
    ];
  };

  news.display = "silent";
}
