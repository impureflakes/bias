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
    active_opacity = 0.88,
    inactive_opacity = 0.88,

    motion_blur = {
      enabled = true,
      samples = 7,
    },

    shadow = {
      enabled      = true,
      range        = 18,
      render_power = 3,
      sharp        = false,
      color        = 0x4D000000,
      offset       = { 0, 3 },
      scale        = 1,
    },

    blur = {
      enabled = true,
      variant = 10, -- haze: pearlescent glass sheen
      xray = false,
      special = false,
      new_optimizations = true,
      size = 2,
      passes = 2,
      noise = 0.01,
      contrast = 1.05,
      brightness = 1.0,
      vibrancy = 0.22,
      vibrancy_darkness = 0.08,
      popups = true,
      haze = {
        intensity = 0.22,
        iridescence = 0.40,
      },
    },
  },
})
