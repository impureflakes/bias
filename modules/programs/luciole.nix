{ self, inputs, ... }: {
  flake.homeModules.luciole =
    {
      pkgs,
      ...
    }:
    {
      imports = [ inputs.luciole.homeModules.default ];

      programs.luciole = {
        enable = true;
        settings = {
          schema_version = 1;
          browser.terminal_command = "kitty -1";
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
