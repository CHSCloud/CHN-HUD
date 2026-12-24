local tyresSettings = require("src.settings.tabs.tyres.tyresSettings")
local pinCheckBox = require("src.ui.buttons.pinCheckBox")
local window = require("common.window")
local language = require("language.language")
local rect = require("src.ui.background.rect")

local tyresData = require("src.data.tyres.tyresData")

local wheels = require("src.hud.tyres.components.wheels")

local tyres = {}

---@type tyresData
local data

function tyres.init()
	data = tyresData.new()
	tyresData.loadTyresData(data)
end

function tyres.windowMain()
	data.wheels = CAR.wheels
	rect.drawRectRounded(vec2(0, 0), data.currentWindowSize, WINDOWS_COLOR, 20 * tyresSettings.store.tyresScale, 20)
	data.currentWindowSize = vec2(350, 250):scale(tyresSettings.store.tyresScale)
	data.wheelsPos = vec2(0, 35):scale(tyresSettings.store.tyresScale)

	local posLeft = 220
	if data.wheels[1].brakeTemperature == 0 or not tyresSettings.store.brakeTempActive then
		posLeft = 150
		data.currentWindowSize.x = 280 * tyresSettings.store.tyresScale 
	end

	if tyresSettings.store.tyresNameActive then
		data.currentWindowSize.y = 285 * tyresSettings.store.tyresScale
		data.wheelsPos = vec2(0, 70):scale(tyresSettings.store.tyresScale)
		ui.setCursor(vec2(15, 15):scale(tyresSettings.store.tyresScale))
		ui.dwriteTextAligned(
			tostring(ac.getTyresName(CAR.index)),
			15 * tyresSettings.store.tyresScale,
			ui.Alignment.Start,
			ui.Alignment.Center,
			vec2(35, 20):scale(tyresSettings.store.tyresScale)
		)
	end

	if tyresSettings.store.idealTempActive then
		data.currentWindowSize.y = 285 * tyresSettings.store.tyresScale
		data.wheelsPos = vec2(0, 70):scale(tyresSettings.store.tyresScale)
		local tempString
		if SELECTED_TEMPERATURE == 1 then
			tempString = string.format("%s: %dºC ~ %dºC", language.get("IDEAL"), tostring(data.optThermal.min), tostring(data.optThermal.max))
		else
			tempString = string.format(
				"%s: %dºF ~ %dºF",
				language.get("IDEAL"),
				tostring(data.optThermal.min * 9 / 5 + 32),
				tostring(data.optThermal.max * 9 / 5 + 32)
			)
		end
		ui.setCursor(vec2(data.currentWindowSize.x - 210 * tyresSettings.store.tyresScale, 15 * tyresSettings.store.tyresScale))
		ui.dwriteTextAligned(
			tempString,
			13 * tyresSettings.store.tyresScale,
			ui.Alignment.End,
			ui.Alignment.Center,
			vec2(200, 20):scale(tyresSettings.store.tyresScale),
			false,
			COLOR.WHITE
		)
	end

	wheels.drawWheelInfo(data, vec2(30 * tyresSettings.store.tyresScale, data.wheelsPos.y), 0)

	wheels.drawWheelInfo(data, vec2(posLeft * tyresSettings.store.tyresScale, data.wheelsPos.y), 1)

	wheels.drawWheelInfo(data, vec2(30 * tyresSettings.store.tyresScale, data.wheelsPos.y + 130 * tyresSettings.store.tyresScale), 2)

	wheels.drawWheelInfo(data, vec2(posLeft * tyresSettings.store.tyresScale, data.wheelsPos.y + 130 * tyresSettings.store.tyresScale), 3)

	window.resize(data.currentWindowSize, WINDOW_NAMES.tyres)

	pinCheckBox.main(WINDOW_NAMES.tyres, window.getWindow(WINDOW_NAMES.tyres):pinned(), data.currentWindowSize)
end

return tyres
