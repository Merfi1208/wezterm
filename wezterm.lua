local wezterm = require 'wezterm'
local config = wezterm.config_builder()


config.term = "wezterm"
-- Font settings
config.font_size = 12
config.line_height = 1.1
--config.font = wezterm.font("MesloLGS Nerd Font")
--config.font = wezterm.font("Ubuntu Nerd Font")
config.font = wezterm.font("JetBrains Mono")
--config.font = wezterm.font("CaskaydiaCove Nerd Font")
--config.font = wezterm.font("DankMono Nerd Font")




-- Colors
config.colors = {
    cursor_bg = "white",
    cursor_border = "white",
}


-- Appearance
config.window_decorations = "RESIZE" -- enleve bar au dessus
--config.hide_tab_bar_if_only_one_tab = true -- enleve barre avec croix

-- Background image with crop (cover effect)
config.background = {
    {
      source = { File = "/home/fmurat--/.config/wezterm/assets/16.png" },
      width = "Cover", --  CROP image au lieu d'étirer
      horizontal_align = "Center", 
      vertical_align = "Middle",
      hsb = {
        brightness = 0.1,
        hue = 1.0,
        saturation = 1.0,
      },
      opacity = 1.0,
    },
  }

-- Misellaneous settings

config.max_fps = 144
config.animation_fps = 60
config.prefer_egl = true


-- Commande F12
config.keys = {
  {
    key = "F11",
    mods = "NONE",
    action = wezterm.action_callback(function(window, pane)
      window:perform_action(wezterm.action.ToggleFullScreen, pane)

      local overrides = window:get_config_overrides() or {}
      overrides.hide_tab_bar_if_only_one_tab = not overrides.hide_tab_bar_if_only_one_tab
      window:set_config_overrides(overrides)
    end),
  },
}

return config
