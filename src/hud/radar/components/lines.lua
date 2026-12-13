local radarSettings = require("src.settings.tabs.radar.radarSettings")
local lines = {}

---@param data radarData
---@param posY number
---@param thickness number
local function drawHorizontalGradient(data, posY, thickness)
    local centerX = data.currentWindowSize.x / 2

    ui.drawRectFilledMultiColor(
        vec2(0, posY - thickness / 2),
        vec2(centerX, posY + thickness / 2),
        COLOR.TRANSPARENT,
        COLOR.WHITE,
        COLOR.WHITE,
        COLOR.TRANSPARENT
    )

    ui.drawRectFilledMultiColor(
        vec2(centerX, posY - thickness / 2),
        vec2(data.currentWindowSize.x, posY + thickness / 2),
        COLOR.WHITE,
        COLOR.TRANSPARENT,
        COLOR.TRANSPARENT,
        COLOR.WHITE
    )
end

---@param data radarData
---@param thickness number
local function drawVerticalGradient(data, thickness)
    local centerX = data.currentWindowSize.x / 2
    local centerY = data.currentWindowSize.y / 2

    ui.drawRectFilledMultiColor(
        vec2(centerX - thickness / 2, 0),
        vec2(centerX + thickness / 2, centerY),
        COLOR.TRANSPARENT,
        COLOR.TRANSPARENT,
        COLOR.WHITE,
        COLOR.WHITE
    )

    ui.drawRectFilledMultiColor(
        vec2(centerX - thickness / 2, centerY),
        vec2(centerX + thickness / 2, data.currentWindowSize.y),
        COLOR.WHITE,
        COLOR.WHITE,
        COLOR.TRANSPARENT,
        COLOR.TRANSPARENT
    )
end

---@param data radarData
---@param carSize vec2
function lines.drawLines(data, carSize)
    local thickness = 2 * radarSettings.store.radarScale
    local centerY = data.currentWindowSize.y / 2

    drawVerticalGradient(data, thickness)
    drawHorizontalGradient(data, centerY - carSize.y / 2, thickness)
    drawHorizontalGradient(data, centerY + carSize.y / 2, thickness)
end

return lines