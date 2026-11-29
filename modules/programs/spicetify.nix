{ self, inputs, ... }:
{
  flake.homeModules.spicetify =
    { pkgs, lib, ... }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

      programs.spicetify = {
        enable = true;
        theme = spicePkgs.themes.catppuccin;
        colorScheme = "custom";
        customColorScheme = {
          text = "e8ecf4";
          subtext = "9aa6bd";
          main = "0d1220";
          main-elevated = "151c2e";
          highlight = "232d47";
          highlight-elevated = "2c3652";
          sidebar = "0d1220";
          player = "0d1220";
          card = "151c2e";
          shadow = "0d1220";
          selected-row = "a8c0ee";
          button = "a8c0ee";
          button-active = "7fbf9b";
          button-disabled = "2c3652";
          tab-active = "232d47";
          notification = "151c2e";
          notification-error = "e2556e";
          equalizer = "a8c0ee";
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
