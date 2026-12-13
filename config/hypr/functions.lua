local M = {}

local smw = require("plugins.split-monitor-workspaces")
local smw_helpers = require("plugins.split-monitor-workspaces.lua.helpers")

local function get_workspace_from_monitor(monitor, index)
	return smw_helpers.get_workspace_from_monitor(monitor, tostring(index))
end

local function get_most_recent_window(windows)
	local most_recent
	for _, window in ipairs(windows) do
		if not most_recent or window.focus_history_id < most_recent.focus_history_id then
			most_recent = window
		end
	end
	return most_recent
end

local function focus_window(window)
	if window then
		hl.dispatch(hl.dsp.focus({ window = window }))
	end
end

function M.swap_workspace_contents(index)
	local monitor = hl.get_active_monitor()
	local current_workspace = monitor and monitor.active_workspace
	if not current_workspace then
		return
	end

	local target_workspace = get_workspace_from_monitor(monitor, index)
	if current_workspace.name == target_workspace then
		return
	end

	local current_windows = hl.get_workspace_windows(current_workspace)
	local target_windows = hl.get_workspace_windows(target_workspace)
	local temporary_workspace = "name:__workspace_swap_" .. os.time() .. "_" .. index
	local next_focus = get_most_recent_window(target_windows)

	for _, window in ipairs(current_windows) do
		hl.dispatch(hl.dsp.window.move({ workspace = temporary_workspace, window = window, follow = false }))
	end
	for _, window in ipairs(target_windows) do
		hl.dispatch(hl.dsp.window.move({ workspace = current_workspace, window = window, follow = false }))
	end
	for _, window in ipairs(current_windows) do
		hl.dispatch(hl.dsp.window.move({ workspace = target_workspace, window = window, follow = false }))
	end

	focus_window(next_focus)
end

function M.swap_monitor_contents()
	local current_monitor = hl.get_active_monitor()
	if not current_monitor then
		return
	end

	local monitors = hl.get_monitors()
	if #monitors < 2 then
		return
	end

	local current_index
	for i, monitor in ipairs(monitors) do
		if monitor.id == current_monitor.id then
			current_index = i
			break
		end
	end
	if not current_index then
		return
	end

	local target_monitor = monitors[current_index % #monitors + 1]
	local workspace_count = smw.get_amount_of_workspaces()
	local active_workspace = current_monitor.active_workspace and current_monitor.active_workspace.name
	local next_focus

	for index = 1, workspace_count do
		local current_workspace = get_workspace_from_monitor(current_monitor, index)
		local target_workspace = get_workspace_from_monitor(target_monitor, index)
		if current_workspace ~= target_workspace then
			local current_windows = hl.get_workspace_windows(current_workspace)
			local target_windows = hl.get_workspace_windows(target_workspace)
			local temporary_workspace = "name:__monitor_swap_" .. os.time() .. "_" .. current_monitor.id .. "_" .. index

			if current_workspace == active_workspace then
				next_focus = get_most_recent_window(target_windows)
			end

			for _, window in ipairs(current_windows) do
				hl.dispatch(hl.dsp.window.move({ workspace = temporary_workspace, window = window, follow = false }))
			end
			for _, window in ipairs(target_windows) do
				hl.dispatch(hl.dsp.window.move({ workspace = current_workspace, window = window, follow = false }))
			end
			for _, window in ipairs(current_windows) do
				hl.dispatch(hl.dsp.window.move({ workspace = target_workspace, window = window, follow = false }))
			end
		end
	end

	focus_window(next_focus)
end

function M.toggle_spotify()
	if #hl.get_windows({ class = "Spotify" }) == 0 then
		hl.dispatch(hl.dsp.exec_cmd("spotify"))
		return
	end
	hl.dispatch(hl.dsp.workspace.toggle_special("spotify"))
end

return M
