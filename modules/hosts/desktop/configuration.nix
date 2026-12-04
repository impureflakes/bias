{ self, inputs, ... }: {
  flake.nixosModules.biasConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.biasHardware
    ];

    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-users = [
        "root"
        "alice"
        "@wheel"
      ];
      # noctalia + hyprland
      substituters = [
        "https://hyprland.cachix.org"
      ];
      extra-substituters = [
        "https://noctalia.cachix.org"
        "https://hyprland.cachix.org"
      ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      ];
    };

    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };

    nix.optimise.automatic = true;

    nixpkgs.config = {
      # rocmSupport = true;
      permittedInsecurePackages = [
        "electron-39.8.10"
      ];
      allowUnfree = true;
    };

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        mesa
        libva
      ];
    };

    security.polkit.enable = true;
    security.polkit.enablePkexecWrapper = true;

    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

    # DO NOT CHANGE THIS VALUE MANUALLY
    system.stateVersion = "26.11"; # Did you read the comment?
  };
}
