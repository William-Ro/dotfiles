# Agent Instructions

Personal Nix flake (NixOS + home-manager for `desktop` and `laptop`). Merging
to `main` changes nothing live: the owner applies with `os <host>` / `hm <home>`.

## Where knowledge lives

The Obsidian vault is the source of truth. Start every session by reading
`SCHEMA` (rules), `ME` (owner), `index` and `brief` (the current-facts digest);
the vault's own design and conventions are in `vault-design`.

- Dotfiles entry point: `wiki/dotfiles/dotfiles` (the hub lists every dotfiles
  page), then `wiki/dotfiles/dotfiles-architecture`,
  `wiki/dotfiles/bootstrap-generator`, `wiki/dotfiles/dotfiles-workflows`,
  `wiki/dotfiles/add-new-host`, `wiki/dotfiles/add-new-module`,
  `wiki/dotfiles/dotfiles-rollback`.
- Rationale lives in topic pages' "Why / history":
  `wiki/dotfiles/dotfiles-ci-and-governance`, `wiki/general/renovate`,
  `wiki/dotfiles/deadnix-statix`, `wiki/general/pr-required-workflow`. Check the
  hub and the topic page before "fixing" something that looks intentional.
- Wiki pages live in `wiki/<project>/` (`homelab`, `dotfiles`, `general`,
  `vault`); search with `folder='wiki/dotfiles'` when the project is known.

Do not edit vault wiki pages. Hand off via vault-handoff to raw/inbox/ only.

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

CI runs only the first four; it builds nothing, so dry-run builds are on you.

Do not add code comments: put rationale in the vault topic page's "Why / history".
Fix root causes, not workarounds.

## Authority gate

Before changing anything with no settled answer (package version, option
values, which modules a host/home imports, hardware settings), confirm an
existing convention or a vault topic page covers it. "It happened to be
set this way" is not authority. If unsettled, stop and ask.

## Stop and ask before

- Changing `system.stateVersion` / `home.stateVersion`.
- Deleting or overwriting `hosts/*/hardware-configuration.nix`.
- Changing the NVIDIA channel in `hosts/desktop/nvidia.nix` (deliberate workaround).
- Changing shared Renovate/CI behavior (`.renovaterc.json` `extends`,
  `renovate.yaml` `uses:`). Hand off a dated entry for the vault topic page
  (`wiki/dotfiles/dotfiles-ci-and-governance`) via vault-handoff and ask the owner.

## Definition of done

`nixfmt --check`, `nix flake check --no-build`, `deadnix` and `statix` pass
locally, and the affected host/home dry-run build succeeds.
