# Agent Instructions

Personal Nix flake (NixOS + home-manager for `desktop` and `laptop`). Merging
to `main` changes nothing live: the owner applies with `os <host>` / `hm <home>`.
Applies to any coding agent.

## Where knowledge lives

Project knowledge is in the Obsidian vault (read `SCHEMA.md` there first):

- `projects/dotfiles/index.md` (entry), `architecture.md`, `bootstrap-generator.md`
- `projects/dotfiles/workflows.md`, `add-new-host.md`, `add-new-module.md`
- `projects/dotfiles/decisions.md` + `projects/dotfiles/decisions/`: ADRs. Check
  before "fixing" something that looks wrong; it may be intentional.
- `projects/dotfiles/rollback.md`: rollback runbook for a bad switch.

## Verification

```sh
nix shell nixpkgs#nixfmt --command \
  find . -name "*.nix" -not -path "./.git/*" -not -name "result" -exec nixfmt --check {} +
nix flake check --no-build
nix shell nixpkgs#deadnix --command deadnix --exclude result
nix shell nixpkgs#statix --command statix check
nix build .#nixosConfigurations.<host>.config.system.build.toplevel --dry-run
nix build .#homeConfigurations.<home>.activationPackage --dry-run
```

CI runs only the first four; it builds nothing, so the dry-run builds are on you.

## Authority gate

Before changing anything with no settled answer (package version, option
values, which modules a host/home imports, hardware settings), confirm an
existing convention or a vault decision record covers it. "It happened to be
set this way" is not authority. If unsettled, stop and ask.

## Stop and ask before

- Changing `system.stateVersion` / `home.stateVersion`.
- Deleting or overwriting `hosts/*/hardware-configuration.nix`.
- Changing the NVIDIA channel in `hosts/desktop/nvidia.nix` (deliberate workaround).
- Changing shared Renovate/CI behavior (`.renovaterc.json` `extends`,
  `renovate.yaml` `uses:`). Propose new decisions as a page in the vault
  (`projects/dotfiles/decisions/`), not in this repo.

## Definition of done

`nixfmt --check`, `nix flake check --no-build`, `deadnix` and `statix` pass
locally, and the affected host/home dry-run build succeeds.
