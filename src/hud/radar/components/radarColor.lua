local utils = require("common.utils")
local window = require("common.window")
local radarSettings = require("src.settings.tabs.radar.radarSettings")

local radarColor = {}

---@param data radarData
---@param myCarPosition vec3
function radarColor.getRadarColor(data, myCarPosition)
	local color = COLOR.TRANSPARENT
	if window.isMouseInWindow(0, data.currentWindowSize.x, 0, data.currentWindowSize.y) or SETTINGS_ACTIVE then
		color = COLOR.WHITE
	else
		local minDistance = math.huge
		for _, car in ipairs(DRIVERS) do
			if car.index ~= 0 then
				local offset = car.lapPosition - myCarPosition
				local distance = offset:length()
				if distance < minDistance then
					minDistance = distance
				end
			end
		end
		if minDistance < radarSettings.store.radarRange then
			color = utils.colorLerp(
				COLOR.TRANSPARENT,
				COLOR.WHITE,
				utils.remapIntervalWithLimits(minDistance, radarSettings.store.radarRange, radarSettings.store.radarRange - 10, 0, 1)
			)
		end
	end

	return color
end

return radarColor
