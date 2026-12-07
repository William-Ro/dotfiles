---
name: delete-comment
description: Audit and delete code comments in this repo, move durable rationale to the vault, and ratchet the comment baseline down. Use when asked to delete comments, clean up comments, or when scripts/check-comments.sh reports new comments.
---

# delete-comment

Comments are banned in this repo (`scripts/check-comments.sh`, baseline `.comment-baseline`). Rationale belongs in the vault "Why / history" of the topic page (`projects/dotfiles/architecture`, `workflows`, `ci-and-governance`), not in code.

## 1. Find comments

```sh
scripts/check-comments.sh        # new comments above the baseline
scripts/check-comments.sh --update && git diff .comment-baseline   # full inventory (revert after)
```

Scope is tracked `.nix`, `.yml`, `.yaml` and `.json` files. Never count or delete:

- functional comments: `# yaml-language-server`, Renovate version pins (`# v1.2.3`, `# main` after `uses:`)
- `//` in Nix (attribute-set merge, not a comment)
- generated `hosts/*/hardware-configuration.nix` headers (AGENTS.md: never modify)
- `.renovaterc.json` comments (shared Renovate behavior: needs owner approval)

## 2. Categorise each comment

| Category | Meaning | Action |
|---|---|---|
| Tautology | Repeats what the code or option name already says | Delete |
| Stale | Refers to code or facts that no longer exist | Delete |
| Excuse | Justifies a hacky implementation | Delete, then `gh issue create` describing the proper fix |
| Decision Record | Non-obvious, durable "why" (hardware fact, deliberate workaround, provenance link) | Move to the vault "Why / history" (dated, cite the source), then delete from code |

Prefer fixing the root cause over keeping a workaround (see vault `projects/dotfiles/workflows` Why / history).

## 3. Apply

1. Create a branch, delete comments with the edit tool, keep blank-line grouping.
2. Write Decision Records to the vault with `edit_note`, bump `updated`, append to `log.md`.
3. File issues for Excuses.
4. Lower the baseline: `scripts/check-comments.sh --update`.
5. Run the full verification from AGENTS.md (nixfmt, flake check, deadnix, statix, comment ratchet, dry-run builds). Deleting comments must not change evaluation: compare `nix eval` or the dry-run derivations before and after if unsure.
6. Report how many comment lines were removed (`git diff --shortstat`) and what is left in the baseline and why.
