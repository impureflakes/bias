{ self, inputs, ... }: {
  flake.nixosModules.umbriel = { pkgs, lib, ... }: {
    programs.umbriel.enable = true;
  };

  flake.homeModules.umbrielConfig = { pkgs, lib, ... }: {
    xdg.configFile."umbriel/config.toml".source = ./config.toml;
  };
}
