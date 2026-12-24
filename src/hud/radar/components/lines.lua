local radarSettings = require("src.settings.tabs.radar.radarSettings")
local lines = {}

---@param pos1 vec2
---@param pos2 vec2
---@param color rgbm
local function drawGradient(pos1, pos2, color)
	ui.drawRectFilledMultiColor(pos1, pos2, COLOR.TRANSPARENT, COLOR.TRANSPARENT, color, color)
end

---@param data radarData
---@param posY number
---@param thickness number
---@param color rgbm
local function drawHorizontalLine(data, posY, thickness, color)
	local centerX = data.currentWindowSize.x / 2

	ui.drawRectFilledMultiColor(
        vec2(0, posY - thickness / 2), 
        vec2(centerX, posY + thickness / 2), 
        COLOR.TRANSPARENT, 
        color, 
        color, 
        COLOR.TRANSPARENT
    )

	ui.drawRectFilledMultiColor(
		vec2(centerX, posY - thickness / 2),
		vec2(data.currentWindowSize.x, posY + thickness / 2),
		color,
		COLOR.TRANSPARENT,
		COLOR.TRANSPARENT,
		color
	)
end

---@param data radarData
---@param carSize vec2
---@param thickness number
---@param color rgbm
local function drawVerticalLines(data, carSize, thickness, color)
	local centerX = data.currentWindowSize.x / 2
	local centerY = data.currentWindowSize.y / 2
    drawGradient( 
        vec2(centerX + thickness, 0), 
        vec2(centerX - thickness, centerY - carSize.y / 2),
        color
    )

	drawGradient(
        vec2(centerX + thickness, data.currentWindowSize.y), 
        vec2(centerX - thickness, centerY + carSize.y / 2),
        color
    )
end

---@param data radarData
---@param carSize vec2
---@param color rgbm
function lines.drawLines(data, carSize, color)
	local thickness = 1 * radarSettings.store.radarScale
	local centerY = data.currentWindowSize.y / 2

    drawVerticalLines(data, carSize, thickness, color)
    drawHorizontalLine(data, centerY - carSize.y / 2, thickness, color)
	drawHorizontalLine(data, centerY + carSize.y / 2, thickness, color)
end

return lines
