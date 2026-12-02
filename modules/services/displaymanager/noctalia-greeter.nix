{ self, inputs, ... }: {
  flake.nixosModules.noctalia-greeter =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      palette = (builtins.fromJSON (builtins.readFile ../../programs/noctalia/bluehour.json)).dark;
    in
    {
      imports = [ self.nixosModules.setFonts ];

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
            font_family = "${config.theme.font.uiFont} Medium";

            palette = {
              primary = palette.mPrimary;
              on_primary = palette.mOnPrimary;
              secondary = palette.mSecondary;
              on_secondary = palette.mOnSecondary;
              tertiary = palette.mTertiary;
              on_tertiary = palette.mOnTertiary;
              error = palette.mError;
              on_error = palette.mOnError;
              surface = palette.mSurface;
              on_surface = palette.mOnSurface;
              surface_variant = palette.mSurfaceVariant;
              on_surface_variant = palette.mOnSurfaceVariant;
              outline = palette.mOutline;
              shadow = palette.mShadow;
              hover = palette.mHover;
              on_hover = palette.mOnHover;
            };
          };
        };
      };
    };
}
