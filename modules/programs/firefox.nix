{ self, inputs, ... }: {
  flake.homeModules.firefox =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      policies = import ../../config/policies-config.nix;
      lockedSettings = lib.mapAttrs (_: pref: pref.Value) policies.Preferences;
    in
    {
      programs.firefox = {
        enable = true;
        package = pkgs.firefox-bin;
        languagePacks = [ "en-US" ];
        policies = policies;

        profiles.default = {
          isDefault = true;
          settings = lockedSettings // {
            # Scale the whole browser on a 4K display running at 100%.
            "layout.css.devPixelsPerPx" = "1.375";

            # fonts
            "browser.display.use_document_fonts" = 1;
            "font.name.monospace.x-western" = config.theme.font.monoFont;
            "font.name.sans-serif.x-western" = config.theme.font.uiFont;
            "font.name.serif.x-western" = config.theme.font.uiFont;
            "font.size.variable.x-western" = 16;
            "font.size.monospace.x-western" = 16;

            "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          };

          userContent = ''
            @-moz-document url-prefix("http") {
              :root,
              body,
              body *:not(i, svg, use, img, pre, code, kbd, samp, tt, [class*="icon"], [class*="symbol"], [class*="fa-"], [class*="mdi"], [class*="glyph"], .fa, .fas, .far, .fab, [aria-hidden="true"]) {
                font-family: "${config.theme.font.uiFont}", "Noto Sans", "Noto Sans CJK JP", "Noto Color Emoji", "Noto Sans Symbols 2", sans-serif !important;
              }
            }
          '';

          search = import ../../config/search-config.nix { inherit pkgs; };
        };
      };
    };
}
