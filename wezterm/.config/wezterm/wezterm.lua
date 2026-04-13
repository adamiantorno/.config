-- Pull in the wezterm API
local wezterm = require 'wezterm'

local is_linux = wezterm.target_triple:find("linux") ~= nil
local is_windows = wezterm.target_triple:find("windows") ~= nil

-- This will hold the configuration.
local config = wezterm.config_builder()

-- default window size
config.initial_cols = 150
config.initial_rows = 40

-- window settings
config.window_close_confirmation = "NeverPrompt"
config.audible_bell = "Disabled"

-- theme
config.font_size = 12
config.font = wezterm.font("JetBrains Mono")
config.default_cursor_style = "BlinkingBar"
config.color_scheme = 'tokyonight_night'

if is_linux then
    config.window_decorations = "RESIZE"
    config.window_background_opacity = 0.85
    config.enable_tab_bar = false
    config.window_padding = {
        left = "0.5cell",
        right = "0.5cell",
        top = "0.25cell",
        bottom = "0.1cell",
    }
elseif is_windows then
    config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
end

return config

