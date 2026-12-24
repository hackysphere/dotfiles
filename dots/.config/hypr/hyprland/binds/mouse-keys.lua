-- Mouse keys (mainMod + CTRL + vim motions or {U,I,O} for left, middle, right click)

local M = {}

function M.mouse_keys(mainMod)
	-- disabled for now
end; local function _(mainMod)
	-- FIXME: this is broken and i don't know why
	-- if timestamp_ms() is refreshed with a hyprland notification it works, otherwise it doesn't
	-- Mouse keys
	local mouse_keys_action = (function()
		local BASE_SPEED = 20
		local MAX_SPEED = 100
		local STEP_AMOUNT = 20
		local TIMEOUT = 100

		local timeout_ts = 0
		local current_speed = 0

		-- this is NOT a unix timestamp, it is just a random "timestamp" that counts in milliseconds
		local function timestamp_ms()
			return os.clock() * 10 * 500
		end

		local function inner_func(vertical, inverted)
			hl.notification.create({ timeout = 1000, text = "THIS IS BROKEN, FIX CONFIG", icon = 3 })
			hl.notification.create({ timeout = 1, text = tostring(timestamp_ms()) })
			if timestamp_ms() > timeout_ts then
				current_speed = BASE_SPEED
			else
				current_speed = current_speed + STEP_AMOUNT
			end
			if current_speed > MAX_SPEED then
				current_speed = MAX_SPEED
			end

			timeout_ts = timestamp_ms() + TIMEOUT

			local out_speed = current_speed
			if inverted then
				out_speed = -current_speed
			end

			local mousepos = hl.get_cursor_pos()
			if vertical then
				-- hl.dispatch(hl.dsp.exec_cmd("ydotool mousemove -x 0 -y " .. out_speed))
				---@diagnostic disable-next-line: need-check-nil
				hl.dispatch(hl.dsp.cursor.move({ x = mousepos.x, y = mousepos.y + out_speed }))
			else
				-- hl.dispatch(hl.dsp.exec_cmd("ydotool mousemove -x " .. out_speed .. " -y 0"))
				---@diagnostic disable-next-line: need-check-nil
				hl.dispatch(hl.dsp.cursor.move({ x = mousepos.x + out_speed, y = mousepos.y }))
			end
		end
		return inner_func
	end)()

	-- FIXME: conflict with vim-binds
	hl.bind(mainMod .. " + CTRL + h", function()
		mouse_keys_action(false, true)
	end, { repeating = true })
	hl.bind(mainMod .. " + CTRL + j", function()
		mouse_keys_action(true, false)
	end, { repeating = true })
	hl.bind(mainMod .. " + CTRL + k", function()
		mouse_keys_action(true, true)
	end, { repeating = true })
	hl.bind(mainMod .. " + CTRL + l", function()
		mouse_keys_action(false, false)
	end, { repeating = true })

	-- FIXME: conflict with vim-binds because of physical layout
	hl.bind(mainMod .. " + CTRL + u", hl.dsp.exec_cmd("ydotool click 0xC0"))
	hl.bind(mainMod .. " + CTRL + i", hl.dsp.exec_cmd("ydotool click 0xC2"))
	hl.bind(mainMod .. " + CTRL + o", hl.dsp.exec_cmd("ydotool click 0xC1"))
	hl.bind(mainMod .. " + CTRL + y", hl.dsp.exec_cmd("ydotool click 0xC6"))
	hl.bind(mainMod .. " + CTRL + p", hl.dsp.exec_cmd("ydotool click 0xC5"))
end

return M
