{ self, inputs, ... }: {
  flake.nixosModules.umbriel = { pkgs, lib, ... }: {
    programs.umbriel.enable = true;
    programs.umbriel.package =
      inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
    programs.umbriel.portalPackage =
      inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-umbriel;
  };

  flake.homeModules.umbrielConfig = { pkgs, lib, config, ... }: {
    home.packages = [
      (pkgs.writeShellApplication {
        name = "ihatedialogue";
        runtimeInputs = [ pkgs.ydotool pkgs.gawk ];
        bashOptions = [ ];
        text = builtins.readFile ./scripts/ihatedialogue.sh;
      })
    ];

    xdg.configFile = {
      "umbriel/config.toml".source = ./config.toml;
      "umbriel/conf/general.toml".source = ./conf/general.toml;
      "umbriel/conf/input.toml".source = ./conf/input.toml;
      "umbriel/conf/layout.toml".source = ./conf/layout.toml;
      "umbriel/conf/outputs.toml".source = ./conf/outputs.toml;
      "umbriel/conf/appearance.toml".source = pkgs.replaceVars ./conf/appearance.toml.in {
        inherit (config.theme.palette)
          surface
          onSurface
          onSurfaceVariant
          primary
          secondary
          tertiary
          error
          shadow
          outline;
      };
      "umbriel/conf/effects.toml".source = ./conf/effects.toml;
      "umbriel/conf/animations.toml".source = ./conf/animations.toml;
      "umbriel/conf/scratchpads.toml".source = ./conf/scratchpads.toml;
      "umbriel/conf/window-rules.toml".source = ./conf/window-rules.toml;
      "umbriel/conf/layer-rules.toml".source = ./conf/layer-rules.toml;
      "umbriel/conf/keybinds.toml".source = ./conf/keybinds.toml;
      "umbriel/effects/fluid.glsl".source = ./effects/fluid.glsl;
      "umbriel/effects/cursor-trail.glsl".source = ./effects/cursor-trail.glsl;
      "umbriel/effects/prism.glsl".source = ./effects/prism.glsl;
      "umbriel/scripts/spotify.sh".source = ./scripts/spotify.sh;
      "umbriel/scripts/screenshot-region.sh".source = ./scripts/screenshot-region.sh;
    };
  };
}
