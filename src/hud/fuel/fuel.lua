local window = require("common.window")
local pinCheckBox = require("src.ui.buttons.pinCheckBox")
local language = require("language.language")
local fuelSettings = require("src.settings.tabs.fuel.fuelSettings")
local fuelData = require("src.data.fuel.fuelData")
local rect = require("src.ui.background.rect")
local utils = require("common.utils")

local fuel = {}

---@type fuelData
local data

function fuel.init()
	data = fuelData.new()
end

function fuel.onSessionStart()
	data = fuelData.new()
end

---@Credits This function was inspired by the "on_game_close" function from CMRT Complete HUD
function fuel.onGameClone()
	local fuelPerLap = MY_CAR.fuelPerLap
	if fuelPerLap > 0 then
		local previousFuelPerLap = ac.storage(ac.getTrackName() .. ac.getCarID(0) .. "previousFuelPerLap", nil)
		---@diagnostic disable-next-line: undefined-field
		previousFuelPerLap:set(fuelPerLap)
	end
end

---@param pos vec2
---@param input string
---@param output string
local function infoFuel(pos, input, output)
	rect.drawRectRounded(
		pos,
		vec2(pos.x + ui.measureDWriteText(input, data.fontContent).x + 10 * fuelSettings.store.fuelScale, pos.y + 20 * fuelSettings.store.fuelScale),
		COLOR.WHITE,
		5 * fuelSettings.store.fuelScale,
		20
	)

	ui.setCursor(pos + vec2(5):scale(fuelSettings.store.fuelScale))
	ui.dwriteTextAligned(
		input,
		data.fontContent,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(data.windowWidth, 20 * fuelSettings.store.fuelScale),
		false,
		COLOR.BLACK
	)

	ui.setCursor(pos + vec2(ui.measureDWriteText(input, data.fontContent).x + 15 * fuelSettings.store.fuelScale))
	ui.dwriteTextAligned(
		output,
		data.fontContent,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(data.windowWidth, 20 * fuelSettings.store.fuelScale),
		false,
		COLOR.WHITE
	)
end

function fuel.windowMain()

	data.fontTitle = 14 * fuelSettings.store.fuelScale
	data.fontContent = 12 * fuelSettings.store.fuelScale

	data.windowWidth = utils.findLenghtLongestString({language.get("FUEL"), language.get("FUEL_PER_LAP"), language.get("LAPS_LEFT")}, data.fontContent).x + 70 * fuelSettings.store.fuelScale
	data.windowHeight = 105 * fuelSettings.store.fuelScale

	rect.drawRectRounded(vec2(0, 0), vec2(data.windowWidth, data.windowHeight), WINDOWS_COLOR, 8 * fuelSettings.store.fuelScale, 20)

	ui.setCursor(
		vec2(
			(data.windowWidth - ui.measureDWriteText(language.get("FUEL"), data.fontTitle).x) / 2 - 10 * fuelSettings.store.fuelScale,
			2 * fuelSettings.store.fuelScale
		)
	)
	ui.image("assets/pedals/Fuel.png", vec2(18, 18):scale(fuelSettings.store.fuelScale), COLOR.WHITE, ui.ImageFit.Fit)
	ui.setCursor(vec2(11, 1):scale(fuelSettings.store.fuelScale))
	ui.dwriteTextAligned(
		language.get("FUEL"),
		data.fontTitle,
		ui.Alignment.Center,
		ui.Alignment.Center,
		vec2(data.windowWidth, 20 * fuelSettings.store.fuelScale),
		false,
		COLOR.WHITE
	)

	ui.drawLine(
		vec2(0, 25 * fuelSettings.store.fuelScale),
		vec2(data.windowWidth, 25 * fuelSettings.store.fuelScale),
		COLOR.WHITE,
		2 * fuelSettings.store.fuelScale
	)

	infoFuel(vec2(10 * fuelSettings.store.fuelScale, 30 * fuelSettings.store.fuelScale), language.get("FUEL"), string.format("%.1fL", math.max(0, MY_CAR.fuel)))

	if MY_CAR.fuelPerLap > 0 then
		infoFuel(
			vec2(10 * fuelSettings.store.fuelScale, 55 * fuelSettings.store.fuelScale),
			language.get("FUEL_PER_LAP"),
			string.format("%.1fL", MY_CAR.fuelPerLap)
		)
		infoFuel(
			vec2(10 * fuelSettings.store.fuelScale, 80 * fuelSettings.store.fuelScale),
			language.get("LAPS_LEFT"),
			string.format("%.1f", MY_CAR.fuel / MY_CAR.fuelPerLap)
		)
	elseif data.previousFuelPerLap > 0 then
		infoFuel(
			vec2(10 * fuelSettings.store.fuelScale, 55 * fuelSettings.store.fuelScale),
			language.get("FUEL_PER_LAP"),
			string.format("%.1fL", data.previousFuelPerLap)
		)
		infoFuel(
			vec2(10 * fuelSettings.store.fuelScale, 80 * fuelSettings.store.fuelScale),
			language.get("LAPS_LEFT"),
			string.format("%.1f", MY_CAR.fuel / data.previousFuelPerLap)
		)
	else
		infoFuel(vec2(10 * fuelSettings.store.fuelScale, 55 * fuelSettings.store.fuelScale), language.get("FUEL_PER_LAP"), "--L")
		infoFuel(vec2(10 * fuelSettings.store.fuelScale, 80 * fuelSettings.store.fuelScale), language.get("LAPS_LEFT"), "--")
	end

	window.resize(vec2(data.windowWidth, data.windowHeight), WINDOW_NAMES.fuel)
	pinCheckBox.main(WINDOW_NAMES.fuel, window.getWindow(WINDOW_NAMES.fuel):pinned(), vec2(data.windowWidth, data.windowHeight))
end

return fuel
