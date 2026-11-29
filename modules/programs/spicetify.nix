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
          main = "121316";
          main-elevated = "1a1c21";
          highlight = "26292f";
          highlight-elevated = "34383f";
          sidebar = "121316";
          player = "121316";
          card = "1a1c21";
          shadow = "0a0b0d";
          selected-row = "a8c0ee";
          button = "a8c0ee";
          button-active = "7fbf9b";
          button-disabled = "34383f";
          tab-active = "26292f";
          notification = "1a1c21";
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
