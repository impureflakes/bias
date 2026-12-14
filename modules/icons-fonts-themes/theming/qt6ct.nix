{ self, inputs, ... }: {
  flake.homeModules.qt6ct =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      c = config.theme.palette;

      # Noctalia's qt template pairs the primary focus color with
      # on_primary_container for the selected text, which is the same blue as
      # the hover background. Generate the scheme instead, using the secondary
      # color for selections and on_secondary for the selected text.
      qtColors = [
        c.onSurface        # windowText
        c.hover            # button
        c.outline          # light
        c.outline          # midlight
        c.shadow           # dark
        c.surface          # mid
        c.onSurface        # text
        c.onSurface        # brightText
        c.onSurface        # buttonText
        c.surface          # base
        c.surfaceVariant   # window
        c.shadow           # shadow
        c.secondary        # highlight
        c.onSecondary      # highlightedText
        c.primary          # link
        c.primary          # linkVisited
        c.surfaceVariant   # alternateBase
        c.surface          # unused
        c.surfaceVariant   # toolTipBase
        c.onSurface        # toolTipText
        c.onSurfaceVariant # placeholderText
        c.primary          # accent
      ];
      qtScheme = builtins.concatStringsSep ", " qtColors;
    in
    {
      qt = {
        enable = true;
        qt6ctSettings = {
          Appearance = {
            color_scheme_path = "$HOME/.config/qt6ct/colors/bias.conf";
            custom_palette = true;
            standard_dialogs = "xdgdesktopportal";
            style = "Darkly";
          };
          Fonts = {
            # -1 point size, 22 pixel size: Qt uses the pixel size as is.
            fixed = "\"${config.theme.font.monoFont},-1,22,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular,0,0\"";
            general = "\"${config.theme.font.uiFont},-1,22,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular,0,0\"";
          };
          Interface = {
            activate_item_on_single_click = 1;
            buttonbox_layout = 0;
            cursor_flash_time = 1000;
            dialog_buttons_have_icons = 1;
            double_click_interval = 400;
            gui_effects = "@Invalid()";
            keyboard_scheme = 2;
            menus_have_icons = true;
            show_shortcuts_in_context_menus = true;
            stylesheets = "@Invalid()";
            toolbutton_style = 4;
            underline_shortcut = 1;
            wheel_scroll_lines = 3;
          };
          SettingsWindow = {
            geometry = "@ByteArray(\x1\xd9\xd0\xcb\0\x3\0\0\0\0\x13\x88\0\0\a\xee\0\0\x1bp\0\0\xf\xb7\0\0\x13\x88\0\0\a\xee\0\0\x1bp\0\0\xf\xb7\0\0\0\0\x2\0\0\0\xf\0\0\0\x13\x88\0\0\a\xee\0\0\x1bp\0\0\xf\xb7)";
          };
          Troubleshooting = {
            force_raster_widgets = 1;
            ignored_applications = "@Invalid()";
          };
        };
      };

      home.packages = [ pkgs.darkly ];

      xdg.configFile."qt6ct/colors/bias.conf".text = ''
        [ColorScheme]
        # Roles follow qpalette: windowText, button, light, midlight, dark,
        # mid, text, brightText, buttonText, base, window, shadow, highlight,
        # highlightedText, link, linkVisited, alternateBase, unused,
        # toolTipBase, toolTipText, placeholderText, accent
        active_colors=${qtScheme}
        disabled_colors=${qtScheme}
        inactive_colors=${qtScheme}
      '';

      # Darkly reads only the opacity values; the colors still come from qt6ct
      xdg.configFile."darklyrc".source = ./darklyrc;

      # Darkly gives top toolbars and menu bars their own KDE header palette.
      # Without kdeglobals it falls back to Breeze Light, which is the white bar
      # in PrismLauncher. Generate it from the same palette as everything else.
      xdg.configFile."kdeglobals".text = ''
        [ColorEffects:Disabled]
        Color=${c.onSurfaceVariant}
        ColorAmount=0.5
        ColorEffect=3
        ContrastAmount=0
        ContrastEffect=0
        IntensityAmount=0
        IntensityEffect=0

        [ColorEffects:Inactive]
        ChangeSelectionColor=true
        Color=${c.surfaceVariant}
        ColorAmount=0.025
        ColorEffect=0
        ContrastAmount=0.1
        ContrastEffect=0
        Enable=true
        IntensityAmount=0
        IntensityEffect=0

        [Colors:Button]
        BackgroundAlternate=${c.hover}
        BackgroundNormal=${c.surfaceVariant}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:Complementary]
        BackgroundAlternate=${c.surfaceVariant}
        BackgroundNormal=${c.surface}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:Header]
        BackgroundAlternate=${c.surfaceVariant}
        BackgroundNormal=${c.surface}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:Header][Inactive]
        BackgroundAlternate=${c.surface}
        BackgroundNormal=${c.surfaceVariant}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurfaceVariant}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurfaceVariant}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:Selection]
        BackgroundAlternate=${c.primary}
        BackgroundNormal=${c.primary}
        DecorationFocus=${c.onPrimary}
        DecorationHover=${c.onPrimary}
        ForegroundActive=${c.onPrimary}
        ForegroundInactive=${c.onPrimary}
        ForegroundLink=${c.onPrimary}
        ForegroundNegative=${c.onPrimary}
        ForegroundNeutral=${c.onPrimary}
        ForegroundNormal=${c.onPrimary}
        ForegroundPositive=${c.onPrimary}
        ForegroundVisited=${c.onPrimary}

        [Colors:Tooltip]
        BackgroundAlternate=${c.surface}
        BackgroundNormal=${c.surfaceVariant}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:View]
        BackgroundAlternate=${c.surfaceVariant}
        BackgroundNormal=${c.surface}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [Colors:Window]
        BackgroundAlternate=${c.surfaceVariant}
        BackgroundNormal=${c.surface}
        DecorationFocus=${c.primary}
        DecorationHover=${c.primary}
        ForegroundActive=${c.onSurface}
        ForegroundInactive=${c.onSurfaceVariant}
        ForegroundLink=${c.primary}
        ForegroundNegative=${c.error}
        ForegroundNeutral=${c.tertiary}
        ForegroundNormal=${c.onSurface}
        ForegroundPositive=${c.tertiary}
        ForegroundVisited=${c.primary}

        [General]
        ColorScheme=Noctalia
        Name=Noctalia
        shadeSortColumn=true

        [KDE]
        contrast=4

        [WM]
        activeBackground=${c.surface}
        activeBlend=${c.onSurface}
        activeForeground=${c.onSurface}
        inactiveBackground=${c.surfaceVariant}
        inactiveBlend=${c.onSurfaceVariant}
        inactiveForeground=${c.onSurfaceVariant}
      '';
    };
}
