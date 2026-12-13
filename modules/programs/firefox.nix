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
            # Keep CSS pixels 1:1 with device pixels at 100% scale so the
            # 26px UI font stays on its grid. Pages keep their own fonts.
            "layout.css.devPixelsPerPx" = "1";

            # Defaults for pages that do not set a font. The browser chrome
            # takes the font from the GTK settings.
            # "browser.display.use_document_fonts" = 1;
            # "font.name.monospace.x-western" = config.theme.font.monoFont;
            # "font.name.sans-serif.x-western" = config.theme.font.uiFont;
            # "font.name.serif.x-western" = config.theme.font.uiFont;
            # "font.size.variable.x-western" = 26;
            # "font.size.monospace.x-western" = 26;

            # "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          };

          # Forced the theme font on every page element. Pages keep their own
          # fonts now, so it stays here disabled instead of being removed.
          # userContent = ''
          #   @-moz-document url-prefix("http") {
          #     :root,
          #     body,
          #     body *:not(i, svg, use, img, pre, code, kbd, samp, tt, [class*="icon"], [class*="symbol"], [class*="fa-"], [class*="mdi"], [class*="glyph"], .fa, .fas, .far, .fab, [aria-hidden="true"]) {
          #       font-family: "${config.theme.font.uiFont}", "Noto Sans", "Noto Sans CJK JP", "Noto Color Emoji", "Noto Sans Symbols 2", sans-serif !important;
          #     }
          #   }
          # '';

          search = import ../../config/search-config.nix { inherit pkgs; };
        };
      };
    };
}
