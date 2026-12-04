{ self, inputs, ... }: {
  flake.nixosModules.updates = { pkgs, lib, config, ... }:
    let
      # Adapted from Afterlight's my-nix-setup (MIT); see LICENSE.
      # The scripts resolve the lockfile through /etc/nixos/flake.nix, the same
      # link nixos-rebuild uses. tmpfiles keeps it pointed at the checkout.
      flakeDir = "${config.users.users.alice.home}/bias";
      findFlake = ''
        flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
        if [[ ! -f "$flake/flake.lock" ]]; then
          echo "Can't find the system flake (/etc/nixos/flake.nix should link to it)." >&2
          exit 1
        fi
      '';

      update = pkgs.writeShellApplication {
        name = "update";
        runtimeInputs = with pkgs; [ coreutils git gnugrep ];
        text = ''
          ${findFlake}
          cd "$flake"
          config_attr="$flake#nixosConfigurations.$(uname -n).config"

          step() { printf '\n\033[1m%s\033[0m\n' "$*"; }
          give_up() {
            git checkout -- flake.lock
            echo "$1"
            echo "Nothing was changed. Try again in a few days."
            exit 1
          }

          if ! git diff --quiet HEAD -- flake.lock; then
            echo "flake.lock in $flake has uncommitted changes."
            echo "Commit them, or undo them with: git -C $flake checkout flake.lock"
            exit 1
          fi

          step "1/3 Looking for newer versions"
          if ! nix flake update; then
            git checkout -- flake.lock
            echo "Couldn't fetch updates (no internet?). Nothing was changed."
            exit 1
          fi
          if git diff --quiet -- flake.lock; then
            echo "Already up to date."
            exit 0
          fi

          step "2/3 Building the new system (nothing is installed yet)"
          if ! nix build --no-link --print-out-paths "$config_attr.system.build.toplevel"; then
            give_up "The new version doesn't build."
          fi

          step "3/3 Installing it for the next boot (asks for your password)"
          if ! sudo nixos-rebuild boot --flake "$flake"; then
            give_up "Installing failed."
          fi
          git commit --quiet -m "chore(flake): update the lockfile" -- flake.lock

          echo
          echo "Done. The new version starts after a reboot; the old one stays in the boot menu."
          read -rp "Reboot now? [y/N] " answer
          if [[ "$answer" == [yY]* ]]; then
            systemctl reboot
          fi
        '';
      };

      rollback = pkgs.writeShellApplication {
        name = "rollback";
        runtimeInputs = with pkgs; [ coreutils ];
        text = ''
          profile=/nix/var/nix/profiles/system
          booted="$(readlink -f /run/booted-system)"

          if [[ "$(readlink -f "$profile")" != "$booted" ]]; then
            # An older generation was picked in the boot menu: keep that one as the default
            gen=""
            for link in "$profile"-*-link; do
              if [[ "$(readlink -f "$link")" == "$booted" ]]; then
                gen="''${link##*/system-}"
                gen="''${gen%-link}"
              fi
            done
            if [[ -z "$gen" ]]; then
              echo "Can't find the generation you booted." >&2
              exit 1
            fi
            echo "Making the generation you booted ($gen) the default..."
            sudo nix-env -p "$profile" --switch-generation "$gen"
            sudo /run/booted-system/bin/switch-to-configuration boot
          else
            echo "Going back to the previous system..."
            sudo nixos-rebuild switch --rollback
          fi

          echo "Now on $(readlink "$profile"). Reboot to be sure everything runs the old version."
          echo "Wait a few days before running 'update' again."
        '';
      };
    in {
      systemd.tmpfiles.rules = [
        "d /etc/nixos 0755 root root -"
        "L+ /etc/nixos/flake.nix - - - - ${flakeDir}/flake.nix"
      ];

      environment.systemPackages = [ update rollback ];
    };
}
