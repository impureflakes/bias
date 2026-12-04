{ self, inputs, ... }: {
    flake.nixosModules.pipewire = { pkgs, lib, ... }: {
        security.rtkit.enable = true;
        services.pipewire = {
            enable = true;
            pulse.enable = true;
          };
      };
  }
