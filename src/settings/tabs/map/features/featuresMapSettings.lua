local language = require("language.language")
local toggleButton = require("src.ui.buttons.toggleButton")
local colorSelector = require("src.ui.selectors.colorSelector")
local button = require("src.ui.buttons.button")

local featuresMapSettings = {}

local defaultValues = {
	sectorsActive = true,
	colorSectors = rgbm.from0255(255, 206, 0, 1),
	drsActive = true,
	colorDRS = rgbm.from0255(0, 255, 0, 1),
}

featuresMapSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		featuresMapSettings.store[key] = value
	end
	featuresMapSettings.store.colorSectors = rgbm.from0255(255, 206, 0, 1)
	featuresMapSettings.store.colorDRS = rgbm.from0255(0, 255, 0, 1)
end

function featuresMapSettings.mainWindow()
	local initPos = 90
	if toggleButton.main("sectors", vec2(20, initPos), featuresMapSettings.store.sectorsActive, language.get("SECTORS")) then
		featuresMapSettings.store.sectorsActive = not featuresMapSettings.store.sectorsActive
	end
	initPos = initPos + 30

	if toggleButton.main("drs", vec2(20, initPos), featuresMapSettings.store.drsActive, language.get("DRS")) then
		featuresMapSettings.store.drsActive = not featuresMapSettings.store.drsActive
	end
	initPos = initPos + 40
	ui.dwriteDrawText(language.get("COLOR"), 12, vec2(20, initPos - 10), COLOR.WHITE)
	initPos = initPos + 10
	featuresMapSettings.store.colorSectors = colorSelector.main(language.get("SECTORS"), featuresMapSettings.store.colorSectors, vec2(20, initPos))
	initPos = initPos + 30
	featuresMapSettings.store.colorDRS = colorSelector.main(language.get("DRS"), featuresMapSettings.store.colorDRS, vec2(20, initPos))
	initPos = initPos + 40

	if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return featuresMapSettings
