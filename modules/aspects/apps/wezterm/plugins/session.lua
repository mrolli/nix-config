-- Save and restore windows, tabs, pane splits and each pane's working
-- directory. Running programs and scrollback are not restored.
--
-- The layout is saved to $XDG_STATE_HOME/wezterm/session.json every
-- `save_interval` seconds and on `M.save_action`. On startup (`gui-startup`)
-- the saved layout is rebuilt; `wezterm start -- <cmd>` skips the restore.
local wezterm = require("wezterm")
local mux = wezterm.mux

local M = {}

M.config = {
  save_interval = 60,
}

local state_dir = (os.getenv("XDG_STATE_HOME") or (wezterm.home_dir .. "/.local/state")) .. "/wezterm"
local state_file = state_dir .. "/session.json"

local json_encode = wezterm.serde and wezterm.serde.json_encode or wezterm.json_encode
local json_decode = wezterm.serde and wezterm.serde.json_decode or wezterm.json_parse

-- Local working directory of a pane, or nil (e.g. remote panes).
local function pane_cwd(pane)
  local url = pane:get_current_working_dir()
  if not url then
    return nil
  end
  -- Older releases return a "file://host/path" string, newer a Url object.
  if type(url) == "string" then
    return url:match("^file://[^/]*(/.*)$")
  end
  return url.scheme == "file" and url.file_path or nil
end

-- Split panes (from tab:panes_with_info()) into a tree. A cut is a column
-- (or row) that no pane crosses; panes are separated by a one-cell divider.
local function build_tree(panes)
  if #panes == 1 then
    local p = panes[1]
    return { cwd = pane_cwd(p.pane), active = p.is_active }
  end

  local axes = {
    { pos = "left", size = "width", direction = "Right" },
    { pos = "top", size = "height", direction = "Bottom" },
  }
  for _, axis in ipairs(axes) do
    for _, candidate in ipairs(panes) do
      local cut = candidate[axis.pos] + candidate[axis.size]
      local first, second = {}, {}
      for _, p in ipairs(panes) do
        if p[axis.pos] + p[axis.size] <= cut then
          table.insert(first, p)
        elseif p[axis.pos] >= cut then
          table.insert(second, p)
        else
          first = nil
          break
        end
      end
      if first and #first > 0 and #second > 0 then
        local lo, hi = math.huge, 0
        for _, p in ipairs(panes) do
          lo = math.min(lo, p[axis.pos])
          hi = math.max(hi, p[axis.pos] + p[axis.size])
        end
        local second_lo = math.huge
        for _, p in ipairs(second) do
          second_lo = math.min(second_lo, p[axis.pos])
        end
        return {
          direction = axis.direction,
          -- Share of the split pane that goes to the new (second) pane.
          size = (hi - second_lo) / (hi - lo),
          first = build_tree(first),
          second = build_tree(second),
        }
      end
    end
  end

  -- No clean cut (should not happen); keep the panes as a column.
  local leaf = build_tree({ panes[1] })
  table.remove(panes, 1)
  return { direction = "Bottom", size = #panes / (#panes + 1), first = leaf, second = build_tree(panes) }
end

local function first_cwd(node)
  while node.first do
    node = node.first
  end
  return node.cwd
end

local function collect()
  local windows = {}
  for _, window in ipairs(mux.all_windows()) do
    local tabs = {}
    for _, tab_info in ipairs(window:tabs_with_info()) do
      table.insert(tabs, {
        active = tab_info.is_active,
        title = tab_info.tab:get_title(),
        layout = build_tree(tab_info.tab:panes_with_info()),
      })
    end
    table.insert(windows, { workspace = window:get_workspace(), tabs = tabs })
  end
  return windows
end

function M.save()
  local windows = collect()
  -- Never replace a saved session with nothing (e.g. while starting up).
  if #windows == 0 then
    return false
  end
  wezterm.run_child_process({ "mkdir", "-p", state_dir })
  local tmp = state_file .. ".tmp"
  local file = io.open(tmp, "w")
  if not file then
    wezterm.log_error("session: cannot write " .. tmp)
    return false
  end
  file:write(json_encode({ version = 1, windows = windows }))
  file:close()
  os.rename(tmp, state_file)
  return true
end

local function load()
  local file = io.open(state_file, "r")
  if not file then
    return nil
  end
  local content = file:read("*a")
  file:close()
  local ok, data = pcall(json_decode, content)
  if not ok or type(data) ~= "table" or data.version ~= 1 then
    wezterm.log_error("session: ignoring unreadable " .. state_file)
    return nil
  end
  return data
end

-- Recreate the splits of `node` inside `pane`; returns the pane to activate.
local function restore_layout(pane, node)
  if not node.first then
    return node.active and pane or nil
  end
  local new_pane = pane:split({
    direction = node.direction,
    size = node.size,
    cwd = first_cwd(node.second),
  })
  local active_first = restore_layout(pane, node.first)
  local active_second = restore_layout(new_pane, node.second)
  return active_first or active_second
end

local function restore(data)
  for _, saved_window in ipairs(data.windows) do
    local window, active_tab, active_pane
    for i, saved_tab in ipairs(saved_window.tabs) do
      local tab, pane
      local cwd = first_cwd(saved_tab.layout)
      if i == 1 then
        tab, pane, window = mux.spawn_window({ workspace = saved_window.workspace, cwd = cwd })
      else
        tab, pane = window:spawn_tab({ cwd = cwd })
      end
      if saved_tab.title and saved_tab.title ~= "" then
        tab:set_title(saved_tab.title)
      end
      local tab_active_pane = restore_layout(pane, saved_tab.layout)
      if saved_tab.active then
        active_tab, active_pane = tab, tab_active_pane
      end
    end
    if active_tab then
      active_tab:activate()
    end
    if active_pane then
      active_pane:activate()
    end
  end
end

-- Key action: save now and confirm with a notification.
M.save_action = wezterm.action_callback(function(window, _)
  if M.save() then
    window:toast_notification("WezTerm", "Session saved", nil, 2000)
  end
end)

function M.setup()
  wezterm.on("gui-startup", function(cmd)
    local data = not (cmd and cmd.args) and load() or nil
    if data and #data.windows > 0 then
      restore(data)
    else
      mux.spawn_window(cmd or {})
    end
  end)

  -- update-status fires about once a second per window and survives config
  -- reloads (a call_after timer chain would not); throttle it to
  -- `save_interval`. wezterm.GLOBAL keeps the timestamp across reloads.
  wezterm.on("update-status", function()
    local now = os.time()
    if now - (wezterm.GLOBAL.session_last_save or 0) >= M.config.save_interval then
      wezterm.GLOBAL.session_last_save = now
      M.save()
    end
  end)
end

return M
