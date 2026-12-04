{ self, inputs, ... }: {
    flake.homeModules.mpd-discord-rpc = { pkgs, lib, config, ... }: {
        services.mpd-discord-rpc = {
            enable = true;
            settings =
              (lib.importTOML ./config.toml)
              // { hosts = [ "/run/user/${toString config.home.uid}/mpd/socket" ]; };
        };
    };
  }
