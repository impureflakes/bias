{ self, inputs, ... }: {
  flake.homeModules.xdgPortals =
    { pkgs, lib, ... }:
    {
      xdg.portal = {
        enable = lib.mkForce true;
        extraPortals = [
          pkgs.xdg-desktop-portal-wlr
        ];
      };

      xdg.portal.config.common = {
        "default" = "umbriel;gtk";
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
}
