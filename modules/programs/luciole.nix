{ self, inputs, ... }: {
  flake.homeModules.luciole =
    {
      config,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.luciole.homeModules.default ];

      # Luciole shares its Places pins with GTK through the bookmarks file.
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

    # Register the FileChooser portal backend system-wide.
    xdg.portal.extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
