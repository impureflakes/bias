{ self, inputs, ... }: {
  flake.homeModules.setFonts = { pkgs, lib, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM Nerd Font";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM Nerd Font";
        };
      };
    };
  };
  flake.nixosModules.setFonts = { pkgs, lib, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM Nerd Font";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM Nerd Font";
        };
      };
    };
  };
}
