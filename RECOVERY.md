# Updating and recovering

## Updating

Run:

```
update
```

It looks for newer versions, builds them, and installs them for the next boot. If anything
fails on the way it restores `flake.lock` and changes nothing. It never updates the system you
are currently using, so keep working and reboot when it suits you.

`update` finds the flake through `/etc/nixos/flake.nix`. That link must point at this repo:

```
sudo ln -s /home/alice/bias/flake.nix /etc/nixos/flake.nix
```

Updating every week or two is plenty.

## Something broke after an update

You can still log in: open a terminal and run

```
rollback
```

then reboot. You are back on the version from before the update. Wait a few days before running
`update` again; broken updates usually get fixed upstream quickly.

`rollback` switches the running system immediately, unlike `update`, which only prepares the next
boot.

## You cannot log in, or the screen stays black

1. Reboot (hold the power button if needed).
2. In the boot menu, open **NixOS generations** and pick the second entry (the one below the
   newest). Older entries are older versions; any of them can be booted.
3. Log in, open a terminal, run `rollback`. It keeps the version you just booted as the default.

No desktop at all? Press `Ctrl+Alt+F3` for a text login, log in, run `rollback`, then `reboot`.

## Good to know

- The weekly cleanup removes generations older than 14 days. The boot menu keeps the 10 newest
  entries.
- `update` only commits `flake.lock` after the build and the boot install succeed. It does not
  commit again if the lock did not change.
- There is no `known-good` tag yet: `rollback` restores the previous generation, but the next
  `update` still starts from the lockfile in the repo. Commit or revert that lockfile by hand
  if a bad update needs to stay out.

## Attribution

The `update` and `rollback` commands are adapted from Afterlight's `my-nix-setup`
(https://github.com/Afterlight0338/my-nix-setup), MIT licensed. The copyright and license text
are in `modules/system/updates.LICENSE`.
