{ self, inputs, ... }: {
  flake.homeModules.gtk =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      palette = (builtins.fromJSON (builtins.readFile ../../programs/noctalia/bluehour.json)).dark;

      # Gruvbox Plus is built from KDE ColorScheme classes. Bake the palette
      # into the SVGs at build time so GTK apps and rofi match the shell too,
      # not just Noctalia and Luciole, which already apply the classes live.
      gruvboxPlusNoctalia = pkgs.runCommand "gruvbox-plus-noctalia-icons" { } ''
        mkdir -p $out/share/icons
        cp -r ${pkgs.gruvbox-plus-icons}/share/icons/Gruvbox-Plus-Dark \
          $out/share/icons/Gruvbox-Plus-Noctalia
        chmod -R u+w $out/share/icons/Gruvbox-Plus-Noctalia
        rm -f $out/share/icons/Gruvbox-Plus-Noctalia/icon-theme.cache

        sed -i 's/^Name=.*/Name=Gruvbox-Plus-Noctalia/' \
          $out/share/icons/Gruvbox-Plus-Noctalia/index.theme

        grep -rlZ 'ColorScheme-' $out/share/icons/Gruvbox-Plus-Noctalia --include='*.svg' |
          xargs -0 -r sed -i -E \
            -e 's/(\.ColorScheme-Text[^}]*color:[[:space:]]*)#[0-9a-fA-F]+/\1${palette.mOnSurface}/g' \
            -e 's/(\.ColorScheme-Highlight[^}]*color:[[:space:]]*)#[0-9a-fA-F]+/\1${palette.mPrimary}/g' \
            -e 's/(\.ColorScheme-NegativeText[^}]*color:[[:space:]]*)#[0-9a-fA-F]+/\1${palette.mError}/g' \
            -e 's/(\.ColorScheme-PositiveText[^}]*color:[[:space:]]*)#[0-9a-fA-F]+/\1${palette.mTertiary}/g' \
            -e 's/(\.ColorScheme-NeutralText[^}]*color:[[:space:]]*)#[0-9a-fA-F]+/\1${palette.mTertiary}/g'

        # The full-colour mimetype and app artwork is painted with literal
        # Gruvbox hex values, so remap those too. Brand colours that are not
        # part of the Gruvbox palette are left alone.
        grep -rlZ -E '#(282828|1d2021|3c3836|504945|665c54|7c6f64|928374|a89984|bdae93|d5c4a1|ebdbb2|fbf1c7|076678|458588|83a598|427b58|689d6a|8ec07c|b8bb26|98971a|79740e|fabd2f|d79921|b57614|fe8019|d65d0e|af3a03|fb4934|cc241d|9d0006|d3869b|b16286|8f3f71|000000|0f0f0f)' \
          $out/share/icons/Gruvbox-Plus-Noctalia --include='*.svg' |
          xargs -0 -r sed -i \
            -e 's/#282828/#121316/g' -e 's/#1d2021/#0a0b0d/g' \
            -e 's/#3c3836/#1a1c21/g' -e 's/#504945/#26292f/g' \
            -e 's/#665c54/#34383f/g' -e 's/#7c6f64/#6b7280/g' \
            -e 's/#928374/#a6b1c6/g' -e 's/#a89984/#a6b1c6/g' \
            -e 's/#bdae93/#c9d2e4/g' -e 's/#d5c4a1/#a6b1c6/g' \
            -e 's/#ebdbb2/#e8ecf4/g' -e 's/#fbf1c7/#f4f7ff/g' \
            -e 's/#076678/#4a66a8/g' -e 's/#458588/#6f93e0/g' \
            -e 's/#83a598/#a8c0ee/g' -e 's/#427b58/#5f9075/g' \
            -e 's/#689d6a/#7fbf9b/g' -e 's/#8ec07c/#9dd4b3/g' \
            -e 's/#b8bb26/#7fbf9b/g' -e 's/#98971a/#5f9075/g' \
            -e 's/#79740e/#4f7a63/g' -e 's/#fabd2f/#d9b96a/g' \
            -e 's/#d79921/#b08f4a/g' -e 's/#b57614/#8a6f3a/g' \
            -e 's/#fe8019/#e0c07a/g' -e 's/#d65d0e/#b08f4a/g' \
            -e 's/#af3a03/#7a6030/g' -e 's/#fb4934/#e2556e/g' \
            -e 's/#cc241d/#b23e54/g' -e 's/#9d0006/#7d2a3c/g' \
            -e 's/#d3869b/#a28fd0/g' -e 's/#b16286/#8b78bd/g' \
            -e 's/#8f3f71/#6f5a9a/g' -e 's/#000000/#0a0b0d/g' \
            -e 's/#0f0f0f/#0a0b0d/g'
      '';
    in
    {
      gtk = {
        enable = true;
        theme = {
          name = "adw-gtk3";
          package = pkgs.adw-gtk3;
        };
        iconTheme = {
          name = "Gruvbox-Plus-Noctalia";
          package = gruvboxPlusNoctalia;
        };
        font = {
          name = config.theme.font.uiFont;
          size = 16;
        };
        cursorTheme = {
          name = "Remus-White";
          size = 32;
        };
        gtk2.extraConfig = ''
          gtk-toolbar-style=GTK_TOOLBAR_ICONS
          gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
          gtk-button-images=0
          gtk-menu-images=0
          gtk-enable-event-sounds=1
          gtk-enable-input-feedback-sounds=0
          gtk-xft-antialias=1
          gtk-xft-hinting=1
          gtk-xft-hintstyle="hintslight"
          gtk-xft-rgba="rgb"
        '';
        gtk3.extraConfig = {
          gtk-toolbar-style = "GTK_TOOLBAR_ICONS";
          gtk-toolbar-icon-size = "GTK_ICON_SIZE_LARGE_TOOLBAR";
          gtk-button-images = 0;
          gtk-menu-images = 0;
          gtk-enable-event-sounds = 1;
          gtk-enable-input-feedback-sounds = 0;
          gtk-xft-antialias = 1;
          gtk-xft-hinting = 1;
          gtk-xft-hintstyle = "hintslight";
          gtk-xft-rgba = "rgb";
          gtk-application-prefer-dark-theme = 1;
        };
        gtk4.extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };
    };
}
