{ self, inputs, ... }:
{
  flake.homeModules.spicetify =
    { pkgs, lib, config, ... }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
      bare = color: lib.removePrefix "#" color;
    in
    {
      imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

      programs.spicetify = {
        enable = true;
        theme = spicePkgs.themes.catppuccin;
        colorScheme = "custom";
        customColorScheme = {
          text = bare config.theme.palette.onSurface;
          subtext = "9aa6bd";
          main = bare config.theme.palette.surface;
          main-elevated = bare config.theme.palette.surfaceVariant;
          highlight = bare config.theme.palette.hover;
          highlight-elevated = bare config.theme.palette.outline;
          sidebar = bare config.theme.palette.surface;
          player = bare config.theme.palette.surface;
          card = bare config.theme.palette.surfaceVariant;
          shadow = bare config.theme.palette.shadow;
          selected-row = bare config.theme.palette.primary;
          button = bare config.theme.palette.primary;
          button-active = bare config.theme.palette.secondary;
          button-disabled = bare config.theme.palette.outline;
          tab-active = bare config.theme.palette.hover;
          notification = bare config.theme.palette.surfaceVariant;
          notification-error = bare config.theme.palette.error;
          equalizer = bare config.theme.palette.primary;
          misc = "9aa6bd";
        };
        enabledExtensions = with spicePkgs.extensions; [
          adblockify
          hidePodcasts
          shuffle
        ];
      };
    };
}
