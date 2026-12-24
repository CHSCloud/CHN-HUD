local radarSettings = require("src.settings.tabs.radar.radarSettings")
local utils = require("common.utils")
local rect = require("src.ui.background.rect")
local cars = {}

---@param data radarData
---@param pos vec2
---@param car table
---@param carSize vec2
---@param distance number
---@param color rgbm
function cars.drawCar(data, pos, car, carSize, distance, color)
    if distance < 8 and car.index ~= 0 then
        local init
        local final
        if pos.x > data.currentWindowSize.x / 2 then
            init = data.currentWindowSize.x / 2
            final = data.currentWindowSize.x
        else
            init = 0
            final = data.currentWindowSize.x / 2
        end

        rect.drawRectRounded(
            vec2(init, pos.y - carSize.y / 2),
            vec2(final, pos.y + carSize.y / 2),
            utils.colorLerp(COLOR.RED, COLOR.YELLOW, distance / 8),
            2,
            20
        )
    end
	rect.drawRectRounded(
		pos - carSize / 2,
		pos + carSize / 2,
		color,
		2,
		20
	)
end

--[[

local size = vec2(utils.remapInterval(carSize.x, 0, 30, 0, data.currentWindowSize.x), utils.remapInterval(carSize.y, 0, 30, 0, data.currentWindowSize.y))

	local halfSize = size / 2
	local sinAngle = math.sin(relativeAngle)
	local cosAngle = math.cos(relativeAngle)

	local corners = {
		vec2(-halfSize.x, -halfSize.y),
		vec2(halfSize.x, -halfSize.y),
		vec2(halfSize.x, halfSize.y),
		vec2(-halfSize.x, halfSize.y),
	}

	ui.pathClear()
	for _, corner in ipairs(corners) do
		local rotatedX = corner.x * cosAngle - corner.y * sinAngle
		local rotatedY = corner.x * sinAngle + corner.y * cosAngle
		ui.pathLineTo(vec2(pos.x + rotatedX, pos.y + rotatedY))
	end
	ui.pathFillConvex(COLOR.WHITE)
]]

return cars