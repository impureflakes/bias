{ self, inputs, ... }: {
  flake.homeModules.nixcord =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      nixpkgs.config.allowUnfreePackages = [
        "discord-phoenix"
      ];

      programs.nixcord = {
        enable = true;
        discord.enable = false;
        discord.phoenix.enable = true;
        discord.phoenix.sunbird.enable = true;
      };
    };
}
