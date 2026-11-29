{ self, inputs, ... }: {
  flake.homeModules.setFonts = { pkgs, lib, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM NF Medium";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM NF Medium";
        };
      };
    };
  };
  flake.nixosModules.setFonts = { pkgs, lib, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM NF Medium";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "AnnotationM NF Medium";
        };
      };
    };
  };
}
