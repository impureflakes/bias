{ self, inputs, ... }: {
    flake.nixosModules.boot = { pkgs, lib, ... }: {
        boot = {
            loader.systemd-boot.enable = true;
            loader.efi.canTouchEfiVariables = true;
            loader.systemd-boot.configurationLimit = 10;
            tmp.cleanOnBoot = true;
            kernelPackages = pkgs.linuxPackages_zen;
            kernelParams = [ "reboot=acpi,warm" ];
          };
      };
  }
