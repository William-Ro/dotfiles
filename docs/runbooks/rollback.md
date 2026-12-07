# Rollback: a bad `nixos-rebuild switch` or `home-manager switch`

Minimal offline copy; full version in the vault at `projects/dotfiles/rollback.md`.

`nix.gc` runs weekly with `--delete-older-than 7d` (`modules/system/nix.nix`), so
generations older than ~7 days may be gone even if still listed.

## NixOS

```sh
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
sudo nixos-rebuild switch --rollback
sudo /nix/var/nix/profiles/system-<N>-link/bin/switch-to-configuration switch
```

If it won't boot, pick an older generation in the systemd-boot menu (`timeout = 0`:
hold a key at boot).

## home-manager

```sh
home-manager generations
/nix/store/<hash>-home-manager-generation/activate
```

Then fix or revert in Git and re-apply with `os <host>` / `hm <home>`.
