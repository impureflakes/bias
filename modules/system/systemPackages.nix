{ self, inputs, ... }: {
  flake.nixosModules.systemPackages = { pkgs, lib, ... }: {
    programs = {
      fish.enable = true;
      zsh.enable = true;
      steam.enable = true;
      gamemode.enable = true;
    };

    environment.systemPackages = with pkgs; [
      git
      microfetch
      duf
      hyprshutdown
      rocmPackages.rocm-smi
      ffmpeg
      wget
      mlocate
      gcc
      glib
      wl-clipboard
      tree-sitter
      psmisc
      terminus_font
      file
      lsof
      pciutils
      usbutils
      jq
      bat
      xdg-user-dirs
    ];
  };
}
