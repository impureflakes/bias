{ self, inputs, ... }: {
  flake.homeModules.luciole =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.luciole.homeModules.default ];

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
