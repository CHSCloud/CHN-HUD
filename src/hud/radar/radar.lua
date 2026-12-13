local radarData = require("src.data.radar.radarData")
local pinCheckBox = require("src.ui.buttons.pinCheckBox")
local window = require("common.window")
local utils = require("common.utils")

local radarSettings = require("src.settings.tabs.radar.radarSettings")

local cars = require("src.hud.radar.components.cars")
local lines = require("src.hud.radar.components.lines")

local radar = {}

---@type radarData
local data

function radar.init()
	data = radarData.new()
end

function radar.windowMain()
	data.currentWindowSize = vec2(200, 200):scale(radarSettings.store.radarScale)
	--rect.drawRectRounded(vec2(0, 0), vec2(data.currentWindowSize.x, data.currentWindowSize.y), COLOR.GRAY_BG, 5, 20)

	---@Credits This calculated is based on the "Radar" app from CMRT Complete HUD.
	local myCarPosition = CAR.position
	local myCarLook = CAR.look
	local myCarAngle = math.atan2(myCarLook.z, myCarLook.x)
	local rotator = quat():setAngleAxis(myCarAngle + math.pi / 2, 0, 1, 0)

	for _, car in ipairs(Drivers) do
	    ---@Credits This calculated is based on the "Radar" app from CMRT Complete HUD.
        local offset = car.lapPosition - myCarPosition
        local distance = offset:length()
        offset = offset:normalize():rotate(rotator)

        local scaler = utils.remapInterval(distance, 0, radarSettings.store.radarRange, 0, 1)
        local screenOffset = vec2(offset.x, offset.z) * scaler
        local screenPos = data.currentWindowSize / 2 + screenOffset * data.currentWindowSize

        --local carAngle = math.atan2(car.look.z, car.look.x)
        --local relativeAngle = carAngle - myCarAngle
        local carSize = vec2(
            utils.remapInterval(car.carSize.x, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.x),
            utils.remapInterval(car.carSize.y, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.y)
        )
        cars.drawCar(data, screenPos, car, carSize, distance)
	end

    lines.drawLines(
        data, 
        vec2(
            utils.remapInterval(Drivers[CAR.racePosition].carSize.x, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.x),
            utils.remapInterval(Drivers[CAR.racePosition].carSize.y, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.y)
        )
    )

    window.resize(data.currentWindowSize, "CHN Radar")
	pinCheckBox.main(radarSettings.store.radarScale, "CHN Radar", window.getWindow("CHN Radar"):pinned(), vec2(data.currentWindowSize.x, data.currentWindowSize.y))
end

return radar
