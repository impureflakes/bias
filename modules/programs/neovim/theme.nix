{ self, inputs, ... }: {
  flake.homeModules.neovimTheme = { pkgs, lib, config, ... }: {
    programs.nvf.settings.vim = {
      theme.enable = false;
      extraPlugins = {
        rose-pine = {
          package = pkgs.vimPlugins.rose-pine;
          setup = ''
            require("rose-pine").setup({
                variant = "main",
                dark_variant = "main",
                dim_inactive_windows = false,
                extend_background_behind_borders = true,
                enable = {
                    terminal = true,
                    legacy_highlights = false,
                    migrations = true,
                },
                styles = {
                    bold = true,
                    italic = true,
                    transparency = true,
                },
                palette = {
                    main = {
                        base = "${config.theme.palette.surface}",
                        surface = "${config.theme.palette.surfaceVariant}",
                        overlay = "${config.theme.palette.hover}",
                        muted = "${config.theme.palette.onSurfaceVariant}",
                        rose_bright = "${config.theme.palette.onSurface}",
                        subtle = "${config.theme.palette.onSurfaceVariant}",
                        text = "${config.theme.palette.onSurface}",
                        love = "${config.theme.palette.error}",
                        gold = "${config.theme.palette.secondary}",
                        rose = "${config.theme.palette.primary}",
                        pine = "${config.theme.palette.secondary}",
                        foam = "${config.theme.palette.primary}",
                        iris = "${config.theme.palette.primary}",
                        highlight_low = "${config.theme.palette.surfaceVariant}",
                        highlight_med = "${config.theme.palette.hover}",
                        highlight_high = "${config.theme.palette.outline}",
                    },
                },
                highlight_groups = {
                    Comment = { fg = "muted", italic = true },
                    VertSplit = { fg = "surface", bg = "surface" },
                    CursorLine = { bg = "highlight_low" },
                    CursorLineNr = { fg = "rose_bright", bold = true },
                    LineNr = { fg = "muted" },
                    Visual = { fg = "${config.theme.palette.surface}", bg = "${config.theme.palette.primary}" },
                    Search = { fg = "base", bg = "gold" },
                    IncSearch = { fg = "base", bg = "rose" },
                    MatchParen = { fg = "pine", bold = true },
                    StatusLine = { fg = "text", bg = "surface" },
                    StatusLineNC = { fg = "muted", bg = "base" },
                    Pmenu = { fg = "text", bg = "surface" },
                    PmenuSel = { fg = "base", bg = "rose" },
                    PmenuThumb = { bg = "iris" },
                    DiagnosticError = { fg = "love" },
                    DiagnosticWarn = { fg = "gold" },
                    DiagnosticInfo = { fg = "foam" },
                    DiagnosticHint = { fg = "iris" },
                    GitSignsAdd = { fg = "pine" },
                    GitSignsChange = { fg = "gold" },
                    GitSignsDelete = { fg = "love" },
                    ["@keyword"] = { fg = "iris", italic = true },
                    ["@function"] = { fg = "rose" },
                    ["@string"] = { fg = "gold" },
                    ["@variable"] = { fg = "text" },
                    ["@constant"] = { fg = "foam" },
                    ["@type"] = { fg = "foam", italic = true },
                    ["@comment"] = { fg = "muted", italic = true },
                    ["@punctuation"] = { fg = "subtle" },
                    ["@tag"] = { fg = "love" },
                    ["@property"] = { fg = "pine" },
                },
            })
            vim.cmd("colorscheme rose-pine")
          '';
        };
      };
    };
  };
}
