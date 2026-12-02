{ self, inputs, ... }: {
  flake.homeModules.firefox =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      programs.firefox = {
        enable = true;
        package = pkgs.firefox-bin;
        languagePacks = [ "en-US" ];
        policies = import ../../config/policies-config.nix;

        profiles.default = {
          isDefault = true;
          settings = {
            "browser.aboutConfig.showWarning" = false;
            "browser.tabs.warnOnClose" = false;
            "media.videocontrols.picture-in-picture.video-toggle.enabled" = true;
            "browser.gesture.swipe.left" = "";
            "browser.gesture.swipe.right" = "";
            "browser.tabs.hoverPreview.enabled" = true;
            "browser.newtabpage.activity-stream.feeds.topsites" = false;
            "browser.topsites.contile.enabled" = false;
            "browser.translations.enable" = false;
            "privacy.resistFingerprinting" = false;
            "privacy.resistFingerprinting.randomization.canvas.use_siphash" = true;
            "privacy.resistFingerprinting.randomization.daily_reset.enabled" = true;
            "privacy.resistFingerprinting.randomization.daily_reset.private.enabled" = true;
            "privacy.resistFingerprinting.block_mozAddonManager" = true;
            "privacy.spoof_english" = 1;
            "privacy.firstparty.isolate" = false;
            "network.cookie.cookieBehavior" = 5;
            "dom.battery.enabled" = false;
            "gfx.webrender.all" = true;
            # Scale the whole browser on a 4K display running at 100%.
            "layout.css.devPixelsPerPx" = "1.25";
            "network.http.http3.enabled" = true;
            "network.socket.ip_addr_any.disabled" = true;
            "browser.ai.control.default" = "none";
            "browser.ai.control.linkPreviewKeyPoints" = "none";
            "browser.ai.control.pdfjsAltText" = "none";
            "browser.ai.control.sidebarChatbot" = "none";
            "browser.ai.control.smartTabGroups" = "none";
            "browser.ai.control.smartWindow" = "none";
            "browser.ai.control.translations" = "none";
            "browser.ml.enable" = false;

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
