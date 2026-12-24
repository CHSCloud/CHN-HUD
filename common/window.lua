local window = {}

local windowNames = {
	WINDOW_NAMES.settings,
	WINDOW_NAMES.pedals,
	WINDOW_NAMES.pitLane,
	WINDOW_NAMES.sessionLaps,
	WINDOW_NAMES.startingLights,
	WINDOW_NAMES.sessionFlags,
	WINDOW_NAMES.deltaBar,
	WINDOW_NAMES.map,
	WINDOW_NAMES.leaderboard,
	WINDOW_NAMES.tyres,
	WINDOW_NAMES.fuel,
	WINDOW_NAMES.radar,
}

local defaultValues = {
	pinAllApps = false,
}

window.store = ac.storage(defaultValues)

local pinStorage = ac.storage({
	[WINDOW_NAMES.settings] = false,
	[WINDOW_NAMES.pedals] = false,
	[WINDOW_NAMES.pitLane] = false,
	[WINDOW_NAMES.sessionLaps] = false,
	[WINDOW_NAMES.startingLights] = false,
	[WINDOW_NAMES.sessionFlags] = false,
	[WINDOW_NAMES.deltaBar] = false,
	[WINDOW_NAMES.map] = false,
	[WINDOW_NAMES.leaderboard] = false,
	[WINDOW_NAMES.tyres] = false,
	[WINDOW_NAMES.fuel] = false,
	[WINDOW_NAMES.radar] = false,
})

---@Credits This function was inspired by the "settings.init()" function from CMRT Complete HUD.
function window.init()
	local all = ac.getAppWindows()
	local win
	for i = 1, #all do
		for j = 1, #windowNames do
			if all[i] ~= nil and all[i].title == windowNames[j] then
				if all[i].name ~= nil then
					win = ac.accessAppWindow(all[i].name)
					if win ~= nil then
						if all[i].title ~= WINDOW_NAMES.settings then
							win:setPinned(pinStorage[all[i].title])
						end
						window[windowNames[j]] = win
					end
				end
			end
		end
	end
end

--- @param name string
--- @return ac.AppWindowAccessor | nil
function window.getWindow(name)
	local data = window[name]
	if data == nil then
		return nil
	end
	return data
end

--- @param size vec2
--- @param nameWindow string
function window.resize(size, nameWindow)
	local window = window.getWindow(nameWindow)
	if window == nil then
		return
	end
	local ui_info = ac.getUI()
	window:resize(size * ui_info.uiScale)
end

---@Credits This function was inspired by the "settings.is_inside" function from CMRT Complete HUD.
--- @param x1 number
--- @param x2 number
--- @param y1 number
--- @param y2 number
--- @return boolean
function window.isMouseInWindow(x1, x2, y1, y2)
	local mousePos = ui.mouseLocalPos()
	if mousePos.x < x1 then
		return false
	end
	if mousePos.x > x2 then
		return false
	end
	if mousePos.y < y1 then
		return false
	end
	if mousePos.y > y2 then
		return false
	end
	return true
end

--- @param nameWindow string
--- @return boolean | nil
function window.pinWindow(nameWindow)
	local win = window.getWindow(nameWindow)
	if win == nil then
		return nil
	end
	local pin = win:pinned()
	pinStorage[nameWindow] = not pin
	win:setPinned(not pin)
	window.store.pinAllApps = false
	return not pin
end

--- @param pin boolean
function window.pinAllApps(pin)
	window.store.pinAllApps = pin
	for _, name in ipairs(windowNames) do
		if name ~= WINDOW_NAMES.settings then
			window.getWindow(name):setPinned(pin)
		end
	end
end

return window
