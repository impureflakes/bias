{ self, inputs, ... }: {
  flake.homeModules.foot =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      t = config.theme.palette.terminal;
      hex = lib.removePrefix "#";
    in
    {
      programs.foot = {
        enable = true;
        settings = {
          main = {
            font = "${config.theme.font.monoFont}:size=16";
            # Unifont is drawn on a 16px grid, so take the size as pixels and
            # skip DPI scaling to keep the glyphs pixel exact.
            dpi-aware = "no";
            pad = "5x5";
          };
          "colors-dark" = {
            foreground = hex t.foreground;
            background = hex t.background;
            regular0 = hex t.normal.black;
            regular1 = hex t.normal.red;
            regular2 = hex t.normal.green;
            regular3 = hex t.normal.yellow;
            regular4 = hex t.normal.blue;
            regular5 = hex t.normal.magenta;
            regular6 = hex t.normal.cyan;
            regular7 = hex t.normal.white;
            bright0 = hex t.bright.black;
            bright1 = hex t.bright.red;
            bright2 = hex t.bright.green;
            bright3 = hex t.bright.yellow;
            bright4 = hex t.bright.blue;
            bright5 = hex t.bright.magenta;
            bright6 = hex t.bright.cyan;
            bright7 = hex t.bright.white;
            selection-foreground = hex t.selectionFg;
            selection-background = hex t.selectionBg;
            cursor = "${hex t.cursorText} ${hex t.cursor}";
            alpha = "0.75";
          };
          scrollback.lines = 1600;
          cursor = {
            style = "block";
            blink = "no";
          };
          mouse.hide-when-typing = "yes";
        };
      };
    };
}
