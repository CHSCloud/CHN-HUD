local language = require("language.language")
local utils = require("common.utils")
local slider = require("src.ui.selectors.slider")
local button = require("src.ui.buttons.button")
local droplist = require("src.ui.selectors.droplist")
local toggleButton = require("src.ui.buttons.toggleButton")

local telemetrySettings = {}

local defaultValues = {
	telemetryActive = true,
	telemetryLenght = 250,
	telemetryPeriod = 415,
	telemetryPos = 1,
	telemetryInverted = false,
	telemetryThrottle = true,
	telemetryBrake = true,
	telemetryAbs = false,
	telemetryClutch = false,
	telemetryHandbrake = false,
	telemetryFFB = false,
	telemetryGear = true,
}

telemetrySettings.store = ac.storage(defaultValues)

local positionsTelemetry = {
	language.get("LEFT"),
	language.get("RIGHT"),
}

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		telemetrySettings.store[key] = value
	end
end

function telemetrySettings.mainWindow()
	local posYTelemetry = 110
	local posXTelemetry = 20
	ui.setCursor(vec2(posXTelemetry - 5, posYTelemetry))
	ui.dwriteDrawText(language.get("TELEMETRY"), 12, vec2(posXTelemetry - 5, posYTelemetry - 25), COLOR.WHITE)
	if toggleButton.main("activeTelemetry", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryActive, "") then
		telemetrySettings.store.telemetryActive = not telemetrySettings.store.telemetryActive
	end

	if telemetrySettings.store.telemetryActive then
		posYTelemetry = posYTelemetry + 35
		telemetrySettings.store.telemetryLenght = slider.main(
			language.get("LENGHT"),
			string.format("%.0f", utils.remapInterval(telemetrySettings.store.telemetryLenght, 100, 400, 0, 100)),
			vec2(posXTelemetry, posYTelemetry + 2),
			150,
			telemetrySettings.store.telemetryLenght,
			100,
			400,
			slider.PosText.Start,
			"telemetryLenght"
		)
		posYTelemetry = posYTelemetry + 35
		telemetrySettings.store.telemetryPeriod = slider.main(
			language.get("PERIOD"),
			string.format("%.0f", utils.remapInterval(telemetrySettings.store.telemetryPeriod, 250, 800, 0, 100)),
			vec2(posXTelemetry, posYTelemetry + 2),
			150,
			telemetrySettings.store.telemetryPeriod,
			250,
			800,
			slider.PosText.Start,
			"telemetryPeriod"
		)
		posYTelemetry = posYTelemetry + 35

		telemetrySettings.store.telemetryPos = droplist.main(
			"##telemetryPos",
			language.get("POSITION"),
			vec2(posXTelemetry, posYTelemetry - 4),
			utils.findLenghtLongestString(positionsTelemetry, 12).x + 40,
			telemetrySettings.store.telemetryPos,
			positionsTelemetry,
			droplist.PosText.Start
		)

		posYTelemetry = 90
		posXTelemetry = posXTelemetry + 290
		ui.drawLine(vec2(posXTelemetry - 15, posYTelemetry), vec2(posXTelemetry - 15, posYTelemetry + 170), COLOR.WHITE_LINE, 2)
		posXTelemetry = posXTelemetry + 10
		if
			toggleButton.main("telemetryInverted", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryInverted, language.get("INVERT_GRAPH"))
		then
			telemetrySettings.store.telemetryInverted = not telemetrySettings.store.telemetryInverted
		end
		posYTelemetry = posYTelemetry + 25
		if toggleButton.main("telemetryAbs", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryAbs, language.get("SHOW_ABS_TELEMETRY")) then
			telemetrySettings.store.telemetryAbs = not telemetrySettings.store.telemetryAbs
		end

		posYTelemetry = posYTelemetry + 25
		if toggleButton.main("telemetryGear", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryGear, language.get("GEAR")) then
			telemetrySettings.store.telemetryGear = not telemetrySettings.store.telemetryGear
		end

		posYTelemetry = posYTelemetry + 50
		ui.dwriteDrawText(language.get("PEDALS"), 12, vec2(posXTelemetry - 5, posYTelemetry - 20), COLOR.WHITE)
		if toggleButton.main("telemetryThrottle", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryThrottle, language.get("THROTTLE")) then
			telemetrySettings.store.telemetryThrottle = not telemetrySettings.store.telemetryThrottle
		end

		posYTelemetry = posYTelemetry + 25
		if toggleButton.main("telemetryBrake", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryBrake, language.get("BRAKE")) then
			telemetrySettings.store.telemetryBrake = not telemetrySettings.store.telemetryBrake
		end

		posYTelemetry = posYTelemetry + 25
		if toggleButton.main("telemetryClutch", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryClutch, language.get("CLUTCH")) then
			telemetrySettings.store.telemetryClutch = not telemetrySettings.store.telemetryClutch
		end

		posYTelemetry = posYTelemetry + 25
		if
			toggleButton.main("telemetryHandbrake", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryHandbrake, language.get("HANDBRAKE"))
		then
			telemetrySettings.store.telemetryHandbrake = not telemetrySettings.store.telemetryHandbrake
		end

		posYTelemetry = posYTelemetry + 25
		if
			toggleButton.main("telemetryFFB", vec2(posXTelemetry, posYTelemetry), telemetrySettings.store.telemetryFFB, "FFB")
		then
			telemetrySettings.store.telemetryFFB = not telemetrySettings.store.telemetryFFB
		end
	end

	if button.main(vec2(20, posYTelemetry + 50), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return telemetrySettings
