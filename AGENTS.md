# Agent Instructions

Personal Nix flake (NixOS and home-manager for `desktop` and `laptop`). Merging to `main` changes nothing live. The owner applies with `os <host>` / `hm <home>`.

## Vault

The Obsidian vault is the source of truth. Read `brief` first. Everything else on demand.

- Open a page by slug: `list_notes` (name filter) gives its path. Take the one ending in `/<slug>`, then `read_note`. Unsure of the slug → search `folder='wiki/dotfiles'`.
- Browsing → the hub `wiki/dotfiles/dotfiles` lists every page.
- Stack overview → `dotfiles-architecture`.
- New host → `add-new-host`. New module → `add-new-module`.
- Bootstrap generator → `bootstrap-generator`.
- Day-to-day workflows → `dotfiles-workflows`.
- Rollback → `dotfiles-rollback`.
- CI, Renovate, PR rules → `dotfiles-ci-and-governance`, `renovate`, `pr-required-workflow`.
- deadnix or statix findings → `deadnix-statix`.
- Something looks wrong but may be intentional → read that page's "Why / history" before "fixing" it.

Read `SCHEMA` and `ME` only when you write to the vault. Never edit wiki pages. Hand off with `vault-handoff` to `raw/inbox/`.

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

CI runs only the first four. It builds nothing, so dry-run builds are on you.

## Rules

- No code comments. Rationale goes in the vault's "Why / history", by handoff.
- Fix root causes, not workarounds.

## Authority gate

Changing anything with no settled answer → confirm an existing convention or a vault page covers it. "It happened to be set this way" is not authority. Otherwise stop and ask.

That covers package versions, option values, which modules a host or home imports, and hardware settings.

## Stop and ask

- Changing `system.stateVersion` or `home.stateVersion`.
- Deleting or overwriting `hosts/*/hardware-configuration.nix`.
- Changing the NVIDIA channel in `hosts/desktop/nvidia.nix`. It is a deliberate workaround.
- Changing shared Renovate or CI behavior (`.renovaterc.json` `extends`, `renovate.yaml` `uses:`). Hand off a dated entry for `dotfiles-ci-and-governance` and ask the owner.

## Done

`nixfmt --check`, `nix flake check --no-build`, `deadnix` and `statix` pass locally, and the affected host or home dry-run build succeeds.
