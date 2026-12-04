{ self, inputs, ... }: {
  flake.homeModules.mpd-mpris = { pkgs, lib, config, ... }: {
    services.mpd-mpris = {
      enable = true;
      settings = {
        network = "unix";
        host = "/run/user/${toString config.home.uid}/mpd/socket";
      };
    };
  };
}
