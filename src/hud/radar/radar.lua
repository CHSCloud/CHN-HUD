local radarData = require("src.data.radar.radarData")
local pinCheckBox = require("src.ui.buttons.pinCheckBox")
local window = require("common.window")
local utils = require("common.utils")
local rect = require("src.ui.background.rect")

local radarSettings = require("src.settings.tabs.radar.radarSettings")

local cars = require("src.hud.radar.components.cars")
local lines = require("src.hud.radar.components.lines")
local radarColor = require("src.hud.radar.components.radarColor")

local radar = {}

---@type radarData
local data

function radar.init()
	data = radarData.new()
end

function radar.windowMain()
	data.currentWindowSize = vec2(200, 200):scale(radarSettings.store.radarScale)

	---@Credits This calculated is based on the "Radar" app from CMRT Complete HUD.
	local myCarPosition = CAR.position
	local myCarLook = CAR.look
	local myCarAngle = math.atan2(myCarLook.z, myCarLook.x)
	local rotator = quat():setAngleAxis(myCarAngle + math.pi / 2, 0, 1, 0)

	local radarColor = radarColor.getRadarColor(data, myCarPosition)

	if radarSettings.store.backgroundActive then
		rect.drawRectRounded(
			vec2(0,0),
			data.currentWindowSize,
			rgbm(
				WINDOWS_COLOR.r,
				WINDOWS_COLOR.g,
				WINDOWS_COLOR.b,
				math.min(radarColor.mult, WINDOWS_COLOR.mult) 
			),
			ui.CornerFlags.All,
			20
		)
	end

	for _, car in ipairs(DRIVERS) do
		---@Credits This calculated is based on the "Radar" app from CMRT Complete HUD.
		local offset = car.lapPosition - myCarPosition
		local distance = offset:length()
		offset = offset:normalize():rotate(rotator)

		local scaler = utils.remapInterval(distance, 0, radarSettings.store.radarRange, 0, 1)
		local screenOffset = vec2(offset.x, offset.z) * scaler
		local screenPos = data.currentWindowSize / 2 + screenOffset * data.currentWindowSize

		local carSize = vec2(
			utils.remapInterval(car.carSize.x, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.x),
			utils.remapInterval(car.carSize.y, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.y)
		)
		cars.drawCar(data, screenPos, car, carSize, distance, radarColor)
	end

	if radarSettings.store.linesActive then
		lines.drawLines(
			data,
			vec2(
				utils.remapInterval(DRIVERS[CAR.racePosition].carSize.x, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.x),
				utils.remapInterval(DRIVERS[CAR.racePosition].carSize.y, 0, radarSettings.store.radarRange, 0, data.currentWindowSize.y)
			),
			radarColor
		)
	end

	window.resize(data.currentWindowSize, WINDOW_NAMES.radar)
	pinCheckBox.main(WINDOW_NAMES.radar, window.getWindow(WINDOW_NAMES.radar):pinned(), vec2(data.currentWindowSize.x, data.currentWindowSize.y))
end

return radar
