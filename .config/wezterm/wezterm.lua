local wezterm = require("wezterm")

local config = wezterm.config_builder()

-- Allows Ibus Vietnamese
config.use_ime = true
config.xim_im_name = "ibus"

-- Font
config.font = wezterm.font("IosevkaTerm Nerd Font Mono", {
  weight = "Medium",
})
config.font_size = 18.0

config.font_rules = {
  {
    intensity = "Bold",
    italic = false,
    font = wezterm.font("IosevkaTerm Nerd Font Mono", {
      weight = "Bold",
    }),
  },
  {
    intensity = "Bold",
    italic = true,
    font = wezterm.font("IosevkaTerm Nerd Font Mono", {
      weight = "Bold",
      style = "Italic",
    }),
  },
}

-- Theme
config.color_scheme = "Gruber (base16)"

-- Window behavior
config.window_close_confirmation = "NeverPrompt"
config.adjust_window_size_when_changing_font_size = false

-- Use XWayland backend so GNOME Mutter places new windows on the active cursor/monitor
config.enable_wayland = false

-- Optional quality-of-life
config.enable_tab_bar = false

config.window_decorations = "NONE"

config.warn_about_missing_glyphs = false

return config
