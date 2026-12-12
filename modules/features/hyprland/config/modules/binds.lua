mainMod = nixSettings.input.mainMod or "SUPER"

hl.notification.create({
	text = mainMod,
	timeout = 5000
});

hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(screenshot .. " -m window"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(screenshot .. " -m region"))
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd(screenshot .. " -m output"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lock))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(shutdown))

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(launcher))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))

local function addFocusKey(key, focus)
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus(focus))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move(focus))
end

local function addWorkspaceKey(key, ws)
	addFocusKey(key, { workspace = ws })
end

hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "m-1" }))
addFocusKey("left", { direction = "left" })
addFocusKey("right", { direction = "right" })
addFocusKey("up", { direction = "up" })
addFocusKey("down", { direction = "down" })
addWorkspaceKey("A", "r-1")
addWorkspaceKey("D", "r+1")

local numpadKeys = {
	"KP_End", -- 1
	"KP_Down", -- 2
	"KP_Next", -- 3
	"KP_Left", -- 4
	"KP_Begin", -- 5
	"KP_Right", -- 6
	"KP_Home", -- 7
	"KP_Up", -- 8
	"KP_Prior", -- 9
	"KP_Insert", -- 10
}

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	local npKey = numpadKeys[i]
	addWorkspaceKey(key, i)
	addWorkspaceKey(npKey, i)
end

local function getNextWorkspace()
	local max_id = 0
	local workspaces = hl.get_workspaces() or {}

	for _, ws in pairs(workspaces) do
		if ws.id > max_id then
			max_id = ws.id
		end
	end

	return max_id + 1
end

hl.bind(mainMod .. " + X", function()
	hl.dispatch(hl.dsp.focus({ workspace = getNextWorkspace() }))
end)
hl.bind(mainMod .. " + SHIFT + X", function()
	hl.dispatch(hl.dsp.window.move({ workspace = getNextWorkspace() }))
end)

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })