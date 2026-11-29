{ self, inputs, ... }: {
  flake.homeModules.neovimTheme = { pkgs, lib, ... }: {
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
                        base = "#0d1220",
                        surface = "#151c2e",
                        overlay = "#232d47",
                        muted = "#a6b1c6",
                        rose_bright = "#e8ecf4",
                        subtle = "#a6b1c6",
                        text = "#e8ecf4",
                        love = "#e2556e",
                        gold = "#7fbf9b",
                        rose = "#a8c0ee",
                        pine = "#7fbf9b",
                        foam = "#a8c0ee",
                        iris = "#a8c0ee",
                        highlight_low = "#151c2e",
                        highlight_med = "#232d47",
                        highlight_high = "#2c3652",
                    },
                },
                highlight_groups = {
                    Comment = { fg = "muted", italic = true },
                    VertSplit = { fg = "surface", bg = "surface" },
                    CursorLine = { bg = "highlight_low" },
                    CursorLineNr = { fg = "rose_bright", bold = true },
                    LineNr = { fg = "muted" },
                    Visual = { fg = "#0d1220", bg = "#a8c0ee" },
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
