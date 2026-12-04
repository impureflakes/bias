{ self, inputs, ... }: {
  flake.nixosModules.sddm =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      palette = config.theme.palette;
      thyxThemed = inputs.thyx.packages.${pkgs.system}.default.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          install -Dm644 ${./../../icons-fonts-themes/assets/2341921.jpg} $out/share/sddm/themes/thyx/themebackground.jpeg
          cat > $out/share/sddm/themes/thyx/theme.conf <<EOF
          [General]
          AutoFingerprintOnLoad=true
          Background="./themebackground.jpeg"
          Font="${config.theme.font.uiFont}"
          FontSize="20"
          FormPosition="center"
          Blur="0.03"
          FormBackgroundColor="${palette.surface}"
          LoginFieldBackgroundColor="${palette.surface}"
          LoginFieldTextColor="${palette.onSurface}"
          LoginButtonBackgroundColor="${palette.primary}"
          PasswordFieldBackgroundColor="${palette.surface}"
          PasswordFieldTextColor="${palette.onSurface}"
          PlaceholderTextColor="${palette.onSurface}"
          DateTextColor="${palette.onSurface}"
          TimeTextColor="${palette.tertiary}"
          HourFormat="HH:mm"
          DateFormat="dddd d MMMM"
          HoverLoginButtonBackgroundColor="${palette.secondary}"
          SystemButtonsIconsColor="${palette.onSurface}"
          HoverSystemButtonsIconsColor="${palette.secondary}"
          EnvironmentButtonTextColor="${palette.surface}"
          EOF
        '';
      });
    in
    {
      imports = [
        inputs.thyx.nixosModules.default
        self.nixosModules.setFonts
        self.nixosModules.palette
      ];
      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        thyx = {
          enable = true;
          package = thyxThemed;
        };
      };
    };
}
