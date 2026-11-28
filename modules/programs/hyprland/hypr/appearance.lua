--  █████╗ ██████╗ ██████╗ ███████╗ █████╗ ██████╗  █████╗ ███╗   ██╗ ██████╗███████╗
-- ██╔══██╗██╔══██╗██╔══██╗██╔════╝██╔══██╗██╔══██╗██╔══██╗████╗  ██║██╔════╝██╔════╝
-- ███████║██████╔╝██████╔╝█████╗  ███████║██████╔╝███████║██╔██╗ ██║██║     █████╗
-- ██╔══██║██╔═══╝ ██╔═══╝ ██╔══╝  ██╔══██║██╔══██╗██╔══██║██║╚██╗██║██║     ██╔══╝
-- ██║  ██║██║     ██║     ███████╗██║  ██║██║  ██║██║  ██║██║ ╚████║╚██████╗███████╗
-- ╚═╝  ╚═╝╚═╝     ╚═╝     ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝╚══════╝
-------------------------------------------------------------------------------------
---

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 5,
    col = {
      active_border = {
        colors = {
          "rgba(9bd7f3ff)",
          "rgba(f7a8c4ff)",
          "rgba(ffffffff)",
          "rgba(f7a8c4ff)",
          "rgba(9bd7f3ff)",
        },
        angle = 45,
      },
      inactive_border = "rgba(1a1a1aaa)",
    },
    border_size = 3,
    allow_tearing = false,
    layout = "scrolling",
  },

  cursor = {
    enable_hyprcursor = false,
  },

  decoration = {
    rounding = 12,
    rounding_power = 3,
    active_opacity = 1.0,
    inactive_opacity = 1.0,

    motion_blur = {
      enabled = true,
      samples = 7,
    },

    shadow = {
      enabled      = false,
      range        = 12,
      render_power = 4,
      sharp        = false,
      color        = "rgba(0,0,0,0.19)",
      offset       = { 0, 0 },
      scale        = 1,
    },

    blur = {
      enabled = false,
      xray = false,
      special = false,
      new_optimizations = true,
      size = 2,
      passes = 3,
      noise = 0.05,
      contrast = 1.00,
      vibrancy = 0.00,
    },
  },
})
