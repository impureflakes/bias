{ self, inputs, ... }: {
  flake.homeModules.xdgPortals =
    { pkgs, lib, ... }:
    {
      xdg.portal = {
        enable = lib.mkForce true;
        extraPortals = [
          pkgs.xdg-desktop-portal-wlr
          inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland
        ];
      };

      xdg.portal.config.common = {
        "default" = "umbriel;hyprland;gtk";
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
}
