local language = require("language.language")
local button = require("src.ui.buttons.button")
local toggleButton = require("src.ui.buttons.toggleButton")

local pedalsConfigurationSettings = {}

local defaultValues = {
	throttleActive = true,
	brakeActive = true,
	clutchActive = true,
	handbrakeActive = false,
	ffbActive = false,
	textBarsActive = false,
	pedalLimitsLines = true,
}

pedalsConfigurationSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		pedalsConfigurationSettings.store[key] = value
	end
end

function pedalsConfigurationSettings.mainWindow()
	local initPos = 80
	local posXStyle = 180
	initPos = initPos + 10
	ui.dwriteDrawText(language.get("PEDALS"), 12, vec2(15, initPos), COLOR.WHITE)

	initPos = initPos + 25
	if toggleButton.main("throttle", vec2(20, initPos), pedalsConfigurationSettings.store.throttleActive, language.get("THROTTLE")) then
		pedalsConfigurationSettings.store.throttleActive = not pedalsConfigurationSettings.store.throttleActive
	end

	ui.setCursor(vec2(posXStyle - 5, initPos - 25))
	ui.dwriteDrawText(language.get("PEDAL_STYLE"), 12, vec2(posXStyle - 5, initPos - 25), COLOR.WHITE)
	if toggleButton.main("percentagePedals", vec2(posXStyle, initPos), pedalsConfigurationSettings.store.textBarsActive, language.get("PERCENTAGE_PEDALS")) then
		pedalsConfigurationSettings.store.textBarsActive = not pedalsConfigurationSettings.store.textBarsActive
	end

	initPos = initPos + 25
	if toggleButton.main("limitLines", vec2(posXStyle, initPos), pedalsConfigurationSettings.store.pedalLimitsLines, language.get("LIMIT_LINES")) then
		pedalsConfigurationSettings.store.pedalLimitsLines = not pedalsConfigurationSettings.store.pedalLimitsLines
	end

	ui.setCursor(vec2(20, initPos))
	if toggleButton.main("brake", vec2(20, initPos), pedalsConfigurationSettings.store.brakeActive, language.get("BRAKE")) then
		pedalsConfigurationSettings.store.brakeActive = not pedalsConfigurationSettings.store.brakeActive
	end

	initPos = initPos + 25
	if toggleButton.main("clutch", vec2(20, initPos), pedalsConfigurationSettings.store.clutchActive, language.get("CLUTCH")) then
		pedalsConfigurationSettings.store.clutchActive = not pedalsConfigurationSettings.store.clutchActive
	end

	initPos = initPos + 25
	if toggleButton.main("handbrake", vec2(20, initPos), pedalsConfigurationSettings.store.handbrakeActive, language.get("HANDBRAKE")) then
		pedalsConfigurationSettings.store.handbrakeActive = not pedalsConfigurationSettings.store.handbrakeActive
	end

	initPos = initPos + 25
	if toggleButton.main("ffb", vec2(20, initPos), pedalsConfigurationSettings.store.ffbActive, "FFB") then
		pedalsConfigurationSettings.store.ffbActive = not pedalsConfigurationSettings.store.ffbActive
	end

	initPos = initPos + 35
	if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return pedalsConfigurationSettings
