"""Merge Luciole bookmark icons into the app-owned state file.

Luciole stores Places icons in $XDG_STATE_HOME/luciole/state.toml, not in its
config.toml, so the Nix module cannot write them directly. This reads the
current state, sets the icon on matching bookmark URIs, and writes it back
without touching labels, order, windows, or the last picker folder.
"""

import json
import os
import sys
import tempfile
import tomllib

import tomli_w


def state_path() -> str:
    base = os.environ.get("XDG_STATE_HOME")
    if not base:
        base = os.path.join(os.path.expanduser("~"), ".local", "state")
    return os.path.join(base, "luciole", "state.toml")


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: set-bookmark-icons.py '<json mapping>'", file=sys.stderr)
        return 2

    mapping = json.loads(sys.argv[1])
    path = state_path()

    if not os.path.exists(path):
        print(f"{path} does not exist yet; open Luciole once first")
        return 0

    with open(path, "rb") as handle:
        data = tomllib.load(handle)

    bookmarks = data.get("bookmarks")
    if not isinstance(bookmarks, list):
        print(f"{path} has no bookmark rows")
        return 0

    changed = 0
    for bookmark in bookmarks:
        uri = bookmark.get("uri")
        icon = mapping.get(uri) if isinstance(uri, str) else None
        if icon and bookmark.get("icon") != icon:
            bookmark["icon"] = icon
            changed += 1

    if changed == 0:
        print("Luciole bookmark icons already up to date")
        return 0

    mode = os.stat(path).st_mode & 0o777
    directory = os.path.dirname(path)
    fd, temporary = tempfile.mkstemp(prefix=".state.toml.", dir=directory)
    os.close(fd)
    try:
        with open(temporary, "wb") as handle:
            tomli_w.dump(data, handle)
        os.chmod(temporary, mode)
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)

    print(f"Updated {changed} Luciole bookmark icon(s) in {path}")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as error:
        print(f"luciole bookmark icons: {error}", file=sys.stderr)
        raise SystemExit(1)
