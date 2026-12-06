# Twingate: `online` but homelab traffic times out

Applies to `laptop`, the only host with `twingate.enable = true`
([`hosts/laptop/default.nix`](../../hosts/laptop/default.nix)).

## Symptom

`twingate status` prints `online`, DNS resolves homelab names (for example
`homarr.internal.reli.cc` → `192.168.1.200`), but connections time out.

## Cause

The `Network 192.168.1.0/24` resource needs re-authentication, which can
happen after `twingate.service` restarts (for example during
`nixos-rebuild switch`). Until you re-authenticate, flows stay `SUSPEND`ed. The
client still reports `online`, and the auth notification may not appear.

Confirm in the log:

```sh
journalctl -u twingate -n 100 --no-pager | grep -iE "authentification|SUSPEND"
```

Look for `required authentification, show notification`.

## Fix

```sh
twingate auth "Network 192.168.1.0/24"
```

This opens the browser flow (GitHub login). Then verify:

```sh
curl -skI https://homarr.internal.reli.cc/
```

## If it still fails

If the log shows `failed_connect` on the relay with no auth message, the
Twingate Connector in the homelab is likely offline. Check its status in the
Twingate admin console.
