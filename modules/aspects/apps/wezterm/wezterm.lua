-- Pull in the wezterm API
local wezterm = require("wezterm")
local keybindings = require("keybindings")
local theme = require("theme")
local trackinfo = require("plugins.trackinfo")
local weather = require("plugins.weather")
local statusbar = require("plugins.statusbar")

-- Automatically start wezterm in full-screen mode
-- local mux = wezterm.mux
-- wezterm.on("gui-startup", function()
--   local _, _, window = mux.spawn_window({})
--   window:gui_window():maximize()
-- end)

-- Home Manager relinks these files one by one; a reload in between sees a mix
-- of old and new files (e.g. the old theme.lua). Watching the directories
-- makes the last relink trigger a final reload with the complete set.
for _, dir in ipairs({ "", "/plugins", "/colors" }) do
  wezterm.add_to_config_reload_watch_list(wezterm.config_dir .. dir)
end

-- This table will hold the configuration.
local config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- Install resurrect plugin
local resurrect = wezterm.plugin.require("https://github.com/YedPool/resurrect.wezterm")

-- Make username/project paths clickable. this implies paths like the following are for github.
-- ( "nvim-treesitter/nvim-treesitter" | wbthomason/packer.nvim | wez/wezterm | "wez/wezterm.git" )
-- as long as a full url hyperlink regex exists above this it should not match a full url to
-- github or gitlab / bitbucket (i.e. https://gitlab.com/user/project.git is still a whole clickable url)
config.hyperlink_rules = wezterm.default_hyperlink_rules()
-- table.insert(config.hyperlink_rules, {
--   regex = [[["]?([\w\d]{1}[-\w\d]+)(/){1}([-\w\d\.]+)["]?]],
--   format = 'https://github.com/$1/$3',
-- })
-- Make email addresses clickable
table.insert(config.hyperlink_rules, {
  regex = "\\b\\w+@[\\w-]+(\\.[\\w-]+)+\\b",
  format = "mailto:$0",
})

config.audible_bell = "Disabled"
config.window_decorations = "RESIZE"
config.tab_bar_at_bottom = true
config.color_scheme = theme.name
config.font = wezterm.font_with_fallback({
  "JetBrains Mono",
  { family = "Symbols Nerd Font Mono", scale = 0.8 },
})
config.font_size = 16.0
config.use_cap_height_to_scale_fallback_fonts = true
config.scrollback_lines = 10000

-- tab bar styling
-- https://wezfurlong.org/wezterm/config/appearance.html#native-fancy-tab-bar-appearance
config.window_frame = {
  font = wezterm.font({ family = "Roboto", weight = "Regular" }),
  font_size = 14.0,
  active_titlebar_bg = theme.colors.bg1,
  inactive_titlebar_bg = theme.colors.bg1,
}

config.colors = {
  tab_bar = {
    active_tab = {
      bg_color = theme.colors.accent,
      fg_color = theme.colors.bg1,
    },
    inactive_tab = {
      bg_color = theme.colors.bg2,
      fg_color = theme.colors.fg,
    },
  },
}

-- key bindings - https://wezfurlong.org/wezterm/config/keys.html
config.disable_default_key_bindings = true
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 2000 }
config.keys = keybindings.keys
config.key_tables = keybindings.key_tables
-- option key behaviour - https://wezfurlong.org/wezterm/config/keyboard-concepts.html#macos-left-and-right-option-key
-- config.send_composed_key_when_left_alt_is_pressed = true

-- Setup status bar
statusbar.setup(trackinfo, weather)

wezterm.on("user-var-changed", function(window, pane, name, value)
  local overrides = window:get_config_overrides() or {}
  if name == "ZEN_MODE" then
    local incremental = value:find("+")
    local number_value = tonumber(value)
    if incremental ~= nil then
      while number_value > 0 do
        window:perform_action(wezterm.action.IncreaseFontSize, pane)
        number_value = number_value - 1
      end
      overrides.enable_tab_bar = false
    elseif number_value < 0 then
      window:perform_action(wezterm.action.ResetFontSize, pane)
      overrides.font_size = nil
      overrides.enable_tab_bar = true
    else
      overrides.font_size = number_value
      overrides.enable_tab_bar = false
    end
  end
  window:set_config_overrides(overrides)
end)

-- Setup resurrect
resurrect.setup(config, {
  status_bar = false,
})

-- and finally, return the configuration to wezterm
return config
