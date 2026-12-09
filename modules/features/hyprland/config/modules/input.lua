hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},

		accel_profile = "flat",
		-- force_no_accel = 1,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

local function get_touchpad_name()
	local devices = hl.get_devices()
	for _, dev in pairs(devices) do
		if dev.name and dev.name:lower():find("touchpad") then
			return dev.name
		end
	end
	return nil
end

local touchpad_name = get_touchpad_name()

if touchpad_name then
	hl.device({
		name = touchpad-name,
		accel_profile = "custom 1.0 0.0 1.7 3.4 5.3 7.3"
	})
end