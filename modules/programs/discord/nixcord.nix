{ self, inputs, ... }: {
  flake.homeModules.nixcord =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      imports = [
        inputs.nixcord.homeModules.nixcord
      ];

      programs.nixcord = {
        enable = true;
        discord.enable = false;
        discord.phoenix = {
          enable = true;
          installPackage = false;
          sunbird = {
            enable = true;
            config.plugins = {
              always-expand-roles.enable = true;
              always-super.enable = true;
              bigger-stream-preview.enable = true;
              blur-nsfw.enable = true;
              call-timer.enable = true;
              clear-urls.enable = true;
              collapse-channels.enable = true;
              desktop-themes.enable = true;
              disable-call-idle.enable = true;
              emoji-spam.enable = true;
              fakenitro.enable = true;
              favorite-anything.enable = true;
              fix-embeds.enable = true;
              font-changer.enable = true;
              game-activity-toggle.enable = true;
              gif-names.enable = true;
              gif-paste.enable = true;
              gif-provider-switcher.enable = true;
              global-badges.enable = true;
              hide-composer-buttons.enable = true;
              member-count.enable = true;
              message-logger.enable = true;
              more-quick-reactions.enable = true;
              native-titlebar.enable = true;
              new-guild-settings.enable = true;
              no-accidental-calls.enable = true;
              no-ads.enable = true;
              no-blocked-messages.enable = true;
              no-f1.enable = true;
              no-pending-count.enable = true;
              no-telemetry.enable = true;
              notification-volume.enable = true;
              permissions-viewer.enable = true;
              questify.enable = true;
              quick-delete.enable = true;
              read-all.enable = true;
              relationship-notifier.enable = true;
              reverse-image-search.enable = true;
              reviewdb.enable = true;
              scroll-speed-fix.enable = true;
              send-timestamps.enable = true;
              server-list-indicators.enable = true;
              session-notifier.enable = true;
              show-timeout-duration.enable = true;
              silent-message-toggle.enable = true;
              silent-typing.enable = true;
              spoiler-mode.enable = true;
              spotify-tweaks.enable = true;
              text-replace.enable = true;
              translate.enable = true;
              unsuppress-embeds.enable = true;
              valid-user.enable = true;
              view-icons.enable = true;
              view-raw.enable = true;
              voice-indicator.enable = true;
            };
          };
        };
      };
      home.packages = [
        (pkgs.symlinkJoin {
          name = "discord-phoenix-gst";
          paths = [ config.programs.nixcord.finalPackage.phoenix ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/discord-phoenix \
              --prefix LD_LIBRARY_PATH : ${lib.getLib pkgs.gst_all_1.gst-plugins-base}/lib
          '';
        })
      ];
    };
}
