{ self, inputs, ... }: {
  flake.homeModules.setFonts =
    { lib, ... }:
    {
      options.theme = {
        font = {
          monoFont = lib.mkOption {
            type = lib.types.str;
            default = "CozetteVector";
          };
          uiFont = lib.mkOption {
            type = lib.types.str;
            default = "CozetteVector";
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
            default = "CozetteVector";
          };
          uiFont = lib.mkOption {
            type = lib.types.str;
            default = "CozetteVector";
          };
        };
      };
    };
}
