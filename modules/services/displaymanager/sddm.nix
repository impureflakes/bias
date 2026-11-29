{ self, inputs, ... }: {
  flake.nixosModules.sddm =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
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
          FormBackgroundColor="#121316"
          LoginFieldBackgroundColor="#121316"
          LoginFieldTextColor="#e8ecf4"
          LoginButtonBackgroundColor="#a8c0ee"
          PasswordFieldBackgroundColor="#121316"
          PasswordFieldTextColor="#e8ecf4"
          PlaceholderTextColor="#e8ecf4"
          DateTextColor="#e8ecf4"
          TimeTextColor="#d9b96a"
          HourFormat="HH:mm"
          DateFormat="dddd d MMMM"
          HoverLoginButtonBackgroundColor="#7fbf9b"
          SystemButtonsIconsColor="#e8ecf4"
          HoverSystemButtonsIconsColor="#7fbf9b"
          EnvironmentButtonTextColor="#121316"
          EOF
        '';
      });
    in
    {
      imports = [
        inputs.thyx.nixosModules.default
        self.nixosModules.setFonts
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
