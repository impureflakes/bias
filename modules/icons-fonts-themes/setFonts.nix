{ self, inputs, ... }: {
  flake.homeModules.setFonts = { pkgs, lib, config, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "Berkeley Mono";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "Zen Maru Gothic";
        };
        uiFontMedium = lib.mkOption {
          type = lib.types.str;
          default = "${config.theme.font.uiFont} Medium";
          defaultText = lib.literalExpression ''"''${config.theme.font.uiFont} Medium"'';
          description = "UI family with the Medium weight, for consumers that only accept a family name.";
        };
      };
    };
  };
  flake.nixosModules.setFonts = { pkgs, lib, config, ... }: {
    options.theme = {
      font = {
        monoFont = lib.mkOption {
          type = lib.types.str;
          default = "Berkeley Mono";
        };
        uiFont = lib.mkOption {
          type = lib.types.str;
          default = "Zen Maru Gothic";
        };
        uiFontMedium = lib.mkOption {
          type = lib.types.str;
          default = "${config.theme.font.uiFont} Medium";
          defaultText = lib.literalExpression ''"''${config.theme.font.uiFont} Medium"'';
          description = "UI family with the Medium weight, for consumers that only accept a family name.";
        };
      };
    };
  };
}
