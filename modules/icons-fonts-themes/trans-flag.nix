{ self, inputs, ... }: {
  flake.homeModules.trans-flag =
    { pkgs, lib, ... }:
    let
      transFlag = pkgs.stdenv.mkDerivation {
        pname = "trans-flag-cursor";
        version = "1.0";
        src = ./assets/Trans-Flag;
        dontBuild = true;
        installPhase = ''
          mkdir -p $out/share/icons/Trans-Flag
          cp -r $src/* $out/share/icons/Trans-Flag/
        '';
      };
    in
    {
      home.packages = [ transFlag ];
      home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        x11.enable = true;
        name = "Trans-Flag";
        package = transFlag;
        size = 32;
      };
    };
}
