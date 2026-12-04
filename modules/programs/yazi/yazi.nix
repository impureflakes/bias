{ self, inputs, ... }: {
    flake.homeModules.yazi = { pkgs, lib, config, ... }: {
        programs.yazi = {
            enable = true;
          };
        xdg.configFile."yazi/keymap.toml".source = ./yazi/keymap.toml;
        xdg.configFile."yazi/theme.toml".source = pkgs.replaceVars ./yazi/theme.toml.in {
            inherit (config.theme.palette)
              surface
              surfaceVariant
              primary
              secondary
              error
              onSurface
              onSurfaceVariant;
          };
        xdg.configFile."yazi/yazi.toml".source = ./yazi/yazi.toml;
        xdg.configFile."yazi/package.toml".source = ./yazi/package.toml;
      };
  }
