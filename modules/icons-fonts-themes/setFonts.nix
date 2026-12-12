{ self, inputs, ... }: {
  flake.homeModules.setFonts =
    { lib, ... }:
    {
      options.theme = {
        font = {
          monoFont = lib.mkOption {
            type = lib.types.str;
            default = "Unifont";
          };
          uiFont = lib.mkOption {
            type = lib.types.str;
            default = "Unifont";
          };
        };
      };
    };
  flake.nixosModules.setFonts =
    { lib, ... }:
    {
      options.theme = {
        font = {
          monoFont = lib.mkOption {
            type = lib.types.str;
            default = "Unifont";
          };
          uiFont = lib.mkOption {
            type = lib.types.str;
            default = "Unifont";
          };
        };
      };
    };
}
