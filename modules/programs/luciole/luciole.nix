{ self, inputs, ... }: {
  flake.homeModules.luciole =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      bookmarkIcons = {
        "file://${config.home.homeDirectory}/Downloads" = "download";
        "file://${config.home.homeDirectory}/Documents" = "file-text";
        "file://${config.home.homeDirectory}/Pictures" = "photo";
        "file://${config.home.homeDirectory}/Music" = "music";
        "file://${config.home.homeDirectory}/Videos" = "video";
        "file://${config.home.homeDirectory}/Projects" = "briefcase";
        "file://${config.home.homeDirectory}/bias" = "code";
      };
      bookmarkIconPython = pkgs.python3.withPackages (ps: [ ps."tomli-w" ]);
      setBookmarkIcons = pkgs.writeShellScriptBin "luciole-bookmark-icons" ''
        if ${pkgs.procps}/bin/pgrep -x luciole >/dev/null 2>&1; then
          echo "luciole-bookmark-icons: close Luciole first" >&2
          exit 1
        fi
        exec ${bookmarkIconPython}/bin/python3 ${./set-bookmark-icons.py} ${lib.escapeShellArg (builtins.toJSON bookmarkIcons)}
      '';
    in
    {
      imports = [ inputs.luciole.homeModules.default ];

      home.packages = [ setBookmarkIcons ];
      home.activation.lucioleBookmarkIcons = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        ${setBookmarkIcons}/bin/luciole-bookmark-icons || \
          echo "luciole-bookmark-icons: skipped, close Luciole and run luciole-bookmark-icons" >&2
      '';

      xdg.dataFile."dbus-1/services/org.freedesktop.FileManager1.service".text = ''
        [D-BUS Service]
        Name=org.freedesktop.FileManager1
        Exec=${lib.getExe config.programs.luciole.package} --file-manager-service
      '';

      gtk.gtk3.bookmarks = [
        "file://${config.home.homeDirectory}/Downloads Downloads"
        "file://${config.home.homeDirectory}/Documents Documents"
        "file://${config.home.homeDirectory}/Pictures Pictures"
        "file://${config.home.homeDirectory}/Music Music"
        "file://${config.home.homeDirectory}/Videos Videos"
        "file://${config.home.homeDirectory}/Projects Projects"
        "file://${config.home.homeDirectory}/bias bias"
      ];

      programs.luciole = {
        enable = true;
        settings = {
          schema_version = 1;
          browser = {
            density = "comfortable";
            grid_icon_size = 64;
            terminal_command = "kitty -1";
          };
        };
      };
    };

  flake.nixosModules.luciole = { pkgs, ... }: {
    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole.enable = true;

    xdg.portal.extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
