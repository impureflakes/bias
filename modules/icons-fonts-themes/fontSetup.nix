{ self, inputs, ... }: {
  flake.nixosModules.fontSetup =
    { pkgs, lib, ... }:
    let
      # Berkeley Mono and San Francisco Text cannot be redistributed, so the
      # source zips stay outside the store and are checked by hash.
      mkLocalFont = { pname, version, archive, sha256 }: pkgs.stdenvNoCC.mkDerivation {
        inherit pname version;

        src = pkgs.requireFile {
          name = archive;
          inherit sha256;
          message = ''
            Put ${archive} in the current directory, then run:
              mv ~/fonts/${archive} $PWD/${archive}
              nix-prefetch-url --type sha256 file://$PWD/${archive}
          '';
        };

        nativeBuildInputs = [ pkgs.unzip ];
        unpackPhase = "unzip $src";
        installPhase = ''
          mkdir -p $out/share/fonts/opentype
          install -D -m444 -t $out/share/fonts/opentype *.otf
        '';

        meta = {
          license = lib.licenses.unfree;
          platforms = lib.platforms.all;
        };
      };

      # The theme font is Iosevka Nerd Font now, so Berkeley Mono and Zen Maru
      # Gothic stay defined but uninstalled for an easy revert.
      # berkeleyMono = mkLocalFont {
      #   pname = "berkeley-mono";
      #   version = "2.0";
      #   archive = "berkeley-mono-otf-2.0.zip";
      #   sha256 = "0lllpg8pympncdj8z14la521i0sdrzbsc5lj2cpqmxm6v2rlnaw0";
      # };
      sanFranciscoText = mkLocalFont {
        pname = "san-francisco-text";
        version = "1.0";
        archive = "san-francisco-text-otf.zip";
        sha256 = "0mz2y4h0ayc9b6cvnxgff0aiwqg44b6q078cg0rk237nl089qlnl";
      };
      # zenMaruGothicAll = pkgs.google-fonts.override {
      #   fonts = [ "Zen Maru Gothic" ];
      # };
      # # Install only Medium and Bold so apps that ask for Regular resolve to
      # # Medium. Leaving Regular installed makes the default text too thin.
      # # Patch in the Czech carons so they use Zen's own mark instead of
      # # falling back to DejaVu.
      # zenMaruGothic = pkgs.runCommand "zen-maru-gothic-medium-bold" {
      #   nativeBuildInputs = [ (pkgs.python3.withPackages (ps: [ ps.fonttools ])) ];
      # } ''
      #   mkdir -p $out/share/fonts/truetype
      #   python3 ${./patch-zen-czech.py} \
      #     ${zenMaruGothicAll}/share/fonts/truetype/ZenMaruGothic-Medium.ttf \
      #     $out/share/fonts/truetype/ZenMaruGothic-Medium.ttf
      #   python3 ${./patch-zen-czech.py} \
      #     ${zenMaruGothicAll}/share/fonts/truetype/ZenMaruGothic-Bold.ttf \
      #     $out/share/fonts/truetype/ZenMaruGothic-Bold.ttf
      # '';
    in
    {
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        lib.elem (lib.getName pkg) [
          "berkeley-mono"
          "san-francisco-text"
        ];

      fonts.packages = with pkgs; [
        plemoljp-nf
        nerd-fonts.annotationmono
        nerd-fonts.iosevka
        nerd-fonts.jetbrains-mono
        efont-unicode
        maple-mono.NF-CN-unhinted
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
        shantell-sans
        (google-fonts.override {
          fonts = [ "M PLUS Rounded 1c" ];
        })
        # zenMaruGothic
        # berkeleyMono
        sanFranciscoText
        roboto
      ];
    };
}
