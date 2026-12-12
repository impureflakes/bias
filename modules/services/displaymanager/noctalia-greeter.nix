{ self, inputs, ... }: {
  flake.nixosModules.noctalia-greeter =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    {
      imports = [
        self.nixosModules.setFonts
        self.nixosModules.palette
      ];

      # Make Umbriel's session entry visible to greeters that discover
      # sessions through XDG_DATA_DIRS.
      environment.pathsToLink = [ "/share/wayland-sessions" ];

      services.displayManager.noctalia-greeter = {
        enable = true;
        package = pkgs.noctalia-greeter;
        passwordlessSyncUsers = [ "alice" ];

        settings = {
          session.default = "Umbriel";
          user.default = "alice";

          appearance = {
            scheme = "Synced";
            theme_mode = "dark";
            corner_radius_scale = 0.0;
            font_family = config.theme.font.uiFont;

            palette = {
              primary = config.theme.palette.primary;
              on_primary = config.theme.palette.onPrimary;
              secondary = config.theme.palette.secondary;
              on_secondary = config.theme.palette.onSecondary;
              tertiary = config.theme.palette.tertiary;
              on_tertiary = config.theme.palette.onTertiary;
              error = config.theme.palette.error;
              on_error = config.theme.palette.onError;
              surface = config.theme.palette.surface;
              on_surface = config.theme.palette.onSurface;
              surface_variant = config.theme.palette.surfaceVariant;
              on_surface_variant = config.theme.palette.onSurfaceVariant;
              outline = config.theme.palette.outline;
              shadow = config.theme.palette.shadow;
              hover = config.theme.palette.hover;
              on_hover = config.theme.palette.onHover;
            };
          };
        };
      };
    };
}
