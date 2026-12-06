{ self, inputs, ... }: {
  flake.nixosModules.foreignBinaries = { pkgs, lib, ... }:
    let
      # nixpkgs' library set for AppImages and Electron apps
      appimageArgs = pkgs.appimageTools.defaultFhsEnvArgs;
      # the default set only ships GTK 3, but thin AppImages link GTK 4 directly
      appimageLibs = p: [ p.icu p.gtk4 p.graphene ];
    in {
      programs.nix-ld = {
        enable = true;
        libraries = lib.mkAfter (
          (appimageLibs pkgs)
          ++ (appimageArgs.targetPkgs pkgs)
          ++ (appimageArgs.multiPkgs pkgs)
        );
      };

      programs.appimage = {
        enable = true;
        binfmt = true;
        package = pkgs.appimage-run.override { extraPkgs = appimageLibs; };
      };

      environment.systemPackages = with pkgs; [
        comma
      ];

      programs.nix-index.enable = true;

      # comma reads the prebuilt index; downloading it is cheaper than indexing locally
      systemd.user.services.nix-index-database = {
        description = "Download prebuilt nix-index database for comma";
        path = [ pkgs.curl pkgs.coreutils ];
        script = ''
          dir="$HOME/.cache/nix-index"
          mkdir -p "$dir"
          curl -fsSL -o "$dir/files.tmp" https://github.com/nix-community/nix-index-database/releases/latest/download/index-x86_64-linux
          mv "$dir/files.tmp" "$dir/files"
        '';
        serviceConfig.Type = "oneshot";
      };

      systemd.user.timers.nix-index-database = {
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnCalendar = "weekly";
          Persistent = true;
          RandomizedDelaySec = "1h";
        };
      };
    };
}
