{
  description = "deishuu nixos configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Deliberately no `inputs.nixpkgs.follows`: llm-agents' `packages` output
    # eagerly evaluates every package's meta to filter by platform, so pinning
    # it to an older nixpkgs hard-fails the whole set (ccusage needs
    # `rust_1_100`, absent before nixpkgs 2026-11-2x). Its own nixpkgs is
    # CI-tested and matches the numtide binary cache.
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs =
    inputs:
    import ./bootstrap inputs {
      x86_64-linux = {
        homes.desktop = ./homes/desktop;
        hosts.desktop = ./hosts/desktop;
        homes.laptop = ./homes/laptop;
        hosts.laptop = ./hosts/laptop;
      };
    };
}
