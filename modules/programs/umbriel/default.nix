{ self, inputs, ... }: {
  flake.nixosModules.umbriel = { pkgs, lib, ... }: {
    programs.umbriel.enable = true;
    programs.umbriel.package =
      inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
    programs.umbriel.portalPackage =
      inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-umbriel;
  };

  flake.homeModules.umbrielConfig = { pkgs, lib, ... }: {
    xdg.configFile."umbriel/config.toml".source = ./config.toml;
    xdg.configFile."umbriel/conf".source = ./conf;
    xdg.configFile."umbriel/effects/fluid.glsl".source = ./effects/fluid.glsl;
    xdg.configFile."umbriel/effects/cursor-trail.glsl".source = ./effects/cursor-trail.glsl;
    xdg.configFile."umbriel/scripts/spotify.sh".source = ./scripts/spotify.sh;
    xdg.configFile."umbriel/scripts/screenshot-region.sh".source = ./scripts/screenshot-region.sh;
  };
}
