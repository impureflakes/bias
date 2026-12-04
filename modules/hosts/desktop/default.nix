{ self, inputs, ... }: {
  flake.nixosConfigurations.bias = inputs.nixpkgs.lib.nixosSystem {
    modules = [

      ({ ... }: {
        imports = [ inputs.aagl.nixosModules.default ];
        nix.settings = inputs.aagl.nixConfig;
        programs.anime-game-launcher.enable = true;
      })

      self.nixosModules.biasConfiguration
      self.nixosModules.home-manager
      self.nixosModules.gnome-keyring
      self.nixosModules.defaultShell
      self.nixosModules.cups-printing
      self.nixosModules.pipewire
      self.nixosModules.bluetooth
      self.nixosModules.networking
      self.nixosModules.time-locale
      self.nixosModules.boot
      self.nixosModules.usersAlice
      self.nixosModules.systemPackages
      self.nixosModules.foreignBinaries
      self.nixosModules.updates
      self.nixosModules.consoleSetup
      self.nixosModules.fontSetup
      self.nixosModules.flatpak
      self.nixosModules.locateService
      self.nixosModules.docker
      self.nixosModules.diskAutomount
      self.nixosModules.ydotool
      self.nixosModules.opentabletdriver
      self.nixosModules.umbriel
      self.nixosModules.luciole
      self.nixosModules.noctalia-greeter
    ];
    specialArgs = { inherit inputs; };
  };
}
