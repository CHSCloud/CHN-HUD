local utils = require("common.utils")
local radarSettings = require("src.settings.tabs.radar.radarSettings")

local radarColor = {}

---@param myCarPosition vec3
function radarColor.getRadarColor(myCarPosition)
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

	local color = COLOR.TRANSPARENT
	if minDistance < radarSettings.store.radarRange then
		color = utils.colorLerp(
			COLOR.TRANSPARENT, 
			COLOR.WHITE, 
			utils.remapIntervalWithLimits(minDistance, radarSettings.store.radarRange, radarSettings.store.radarRange - 10, 0, 1)
		)
	end

    return color
end


return radarColor