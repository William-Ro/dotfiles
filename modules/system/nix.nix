{
  config,
  inputs,
  lib,
  ...
}:
{
  time.timeZone = "America/Costa_Rica";

  nix = {
    channel.enable = lib.mkDefault false;

    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      trusted-users = [
        "root"
        "@wheel"
        config.username
      ];

      log-lines = lib.mkDefault 25;

      # llm-agents (Hermes Agent) is only prebuilt on numtide's binary cache.
      # The flake sets these in its own nixConfig, but that is ignored for an
      # untrusted input, so without this hermes-agent is built from source
      # (npm deps + a uv2nix Python env) instead of downloaded.
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      ];

      # Avoid disk full issues
      max-free = lib.mkDefault (3000 * 1024 * 1024);
      min-free = lib.mkDefault (512 * 1024 * 1024);

      # Avoid copying unnecessary stuff over SSH
      builders-use-substitutes = true;

      # Fallback quickly if substituters are not available.
      connect-timeout = lib.mkDefault 5;

      warn-dirty = false;
    };

    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = lib.mapAttrsToList (name: value: "${name}=${value}") (
      lib.filterAttrs (_: value: value ? _type && value._type == "flake") inputs
    );

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    optimise.automatic = true;
  };
}
