# Agent Instructions

Personal Nix flake (NixOS + home-manager for `desktop` and `laptop`). Merging
to `main` changes nothing live: the owner applies with `os <host>` / `hm <home>`.

## Where knowledge lives

Project knowledge is in the Obsidian vault (read `SCHEMA.md` there first):

- `projects/dotfiles/index.md` (entry), `architecture.md`, `bootstrap-generator.md`
- `projects/dotfiles/workflows.md`, `add-new-host.md`, `add-new-module.md`, `rollback.md`
- Rationale lives in topic pages' "Why / history": `projects/dotfiles/ci-and-governance`,
  `entities/renovate`, `entities/deadnix-statix`, `concepts/pr-required-workflow`.
  Check `projects/dotfiles/index` and the topic page before "fixing" something
  that looks intentional.

## Verification

```sh
nix shell nixpkgs#nixfmt --command \
  find . -name "*.nix" -not -path "./.git/*" -not -name "result" -exec nixfmt --check {} +
nix flake check --no-build
nix shell nixpkgs#deadnix --command deadnix --exclude result
nix shell nixpkgs#statix --command statix check
scripts/check-comments.sh
nix build .#nixosConfigurations.<host>.config.system.build.toplevel --dry-run
nix build .#homeConfigurations.<home>.activationPackage --dry-run
```

CI runs only the first five; it builds nothing, so dry-run builds are on you.

Do not add code comments: put rationale in the vault topic page's "Why / history".
Fix root causes, not workarounds. Use the `delete-comment` skill to clean up.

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
  `renovate.yaml` `uses:`). Update the vault topic page
  (`projects/dotfiles/ci-and-governance`) with a dated entry and ask the owner.

## Definition of done

`nixfmt --check`, `nix flake check --no-build`, `deadnix`, `statix` and
`scripts/check-comments.sh` pass locally, and the affected host/home dry-run
build succeeds.
