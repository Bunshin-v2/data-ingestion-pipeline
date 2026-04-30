local wezterm = require 'wezterm'
local act = wezterm.action

return {
  color_scheme = "Builtin Solarized Dark",
  default_prog = { "pwsh.exe", "-NoLogo" },
  launch_menu = {
    { label = "Agentic OS Root", args = { "pwsh.exe", "-NoLogo", "-Command", "Set-Location '" .. wezterm.home_dir .. "'"} },
    { label = "Projects", args = { "pwsh.exe", "-NoLogo", "-Command", "Set-Location .\\para\\10_PROJECTS" } },
    { label = "Resources", args = { "pwsh.exe", "-NoLogo", "-Command", "Set-Location .\\para\\30_RESOURCES" } },
    { label = "Workspaces - Intake", args = { "pwsh.exe", "-NoLogo", "-Command", "Set-Location .\\workspaces\\01_intake" } },
    { label = "Workspaces - Execute", args = { "pwsh.exe", "-NoLogo", "-Command", "Set-Location .\\workspaces\\04_execute" } },
  },
  keys = {
    { key = "I", mods = "CTRL|SHIFT", action = act.SpawnCommandInNewTab { args = { "pwsh.exe", "-NoLogo", "-File", ".\\scripts\\build-folder-index.ps1" } } },
  },
  status_update_interval = 1000,
  window_padding = { left = 10, right = 10, top = 10, bottom = 10 },
}
